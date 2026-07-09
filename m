From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild --elevate run0 --ask-elevate-password --target-host fails with "Access denied" when FIDO2 is enabled for polkit-1 PAM service
Date: Thu, 09 Jul 2026 19:56:59 +0000
Message-ID: <540098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540098
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`nixos-rebuild --elevate run0 --ask-elevate-password --target-host` fails at the final `systemd-run` step with `Failed to start transient service unit: Access denied` when the target host has FIDO2 authentication enabled for the `polkit-1` PAM service (`services.polkit-1.u2fAuth = true`).

The error occurs after closure copying completes, during the remote activation phase. The PAM conversation handled by `polkit-stdin-agent` has two prompts (from `pam_u2f` + `pam_unix`), but the agent's `Responder` consumes the password line on the first (ECHO_ON) prompt, leaving no response for the second (ECHO_OFF) prompt.

### Steps to reproduce

1. On a NixOS target host, enable FIDO2 for the polkit-1 PAM service:
   ```nix
   security.pam.u2f.enable = true;
   security.pam.u2f.control = "sufficient";
   security.pam.u2f.settings.cue = true; # or interactive = true
   security.pam.services.polkit-1.u2fAuth = true;
   system.tools.nixos-rebuild.enableRun0Elevation = true;
   ```

2. The host's polkit-1 PAM stack becomes (order matters):
   - `pam_u2f.so` (sufficient, cue)
   - `pam_unix_ng.so` (sufficient, try_first_pass)
   - `pam_deny.so` (required)

3. From a deployer machine, run:
   ```console
   nixos-rebuild boot \
     --flake .#target-host \
     --target-host user@target-host.lan \
     --elevate run0 \
     --ask-elevate-password
   ```

4. Enter the target host's password when prompted locally.

5. The remote `polkit-stdin-agent` receives the password via SSH pipe (single line), but the PAM conversation has two prompts:
   - `PAM_PROMPT_ECHO_ON` "Insert your FIDO authenticator, then press ENTER."
   - `PAM_PROMPT_ECHO_OFF` "Password:"

   The agent consumes the password line for the ECHO_ON prompt (FIDO cue), leaving nothing for the ECHO_OFF prompt (password), causing authentication failure → `Access denied`.

### Expected behaviour

Deployment should succeed. The password piped via SSH should be used for the password prompt only. ECHO_ON prompts (FIDO cue, YubiKey challenge, etc.) are instructional and should not consume the password.

### Screenshots

_No response_

### Relevant log output

```console
$ run0 nixos-rebuild boot --flake .#myremotehost --target-host curious@myremotehost.lan --elevate run0 --ask-elevate-password
[run0] password for curious@myremotehost.lan:
building the system configuration...
...
(curious@myremotehost.lan) Insert your FIDO authenticator, then press ENTER.
(curious@myremotehost.lan) Password:
copying 13 paths...
...
Failed to start transient service unit: Access denied
```

(The interactive prompts (line 5,6) in the log above are from SSH's keyboard-interactive PAM on the target, not from the polkit agent protocol. The polkit-stdin-agent's PAM conversation is handled internally via D-Bus and the `polkit-agent-helper-1` protocol and is not visible in terminal output. PS: If I understand the internals of nixos-rebuild-ng correctly...)

Old `polkit-stdin-agent` has no debug logging in `Responder::next()`, so there is no direct trace of the consumed line. The mechanism is inferred from the PAM stack order and the single-line pipe input:

1. `nixos-rebuild` pipes a single password line (`password\n`) via `subprocess.run(input=…)` → SSH → remote `polkit-stdin-agent --password-fd=0`.
2. Remote PAM stack issues two prompts:
   - `PAM_PROMPT_ECHO_ON` "Insert your FIDO authenticator…"
   - `PAM_PROMPT_ECHO_OFF` "Password:"
3. `Responder::next()` calls `BufReader::next_line()` once per prompt. The first call (ECHO_ON) reads and **consumes** the only line from the pipe. The second call (ECHO_OFF) gets EOF → returns `None` → authentication fails.

When the FIDO hardware key **is** present on the target host, `pam_u2f` succeeds immediately and there is only one prompt, so the issue does not manifest. This makes it a sporadic failure tied to FIDO key availability on the target.

### Additional context

Will be fixed in https://codeberg.org/r-vdp/polkit-stdin-agent/pulls/24
Have tested in https://github.com/Curious-r/nix-config/tree/test/polkit-stdin-agent-patch

### System metadata

_No response_

### Notify maintainers

@r-vdp

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540098
