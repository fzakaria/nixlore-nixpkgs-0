From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/comfyui: state directory is hardcoded, models cannot be kept outside /var/lib/comfyui
Date: Sat, 15 Aug 2026 12:51:56 +0000
Message-ID: <552971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552971
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Nixpkgs version

Unstable (26.11)

## Describe the bug

`services.comfyui` writes `/var/lib/comfyui` into three places and exposes no option to change it:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/comfyui.nix

```nix
services.comfyui.extraArgs = [
  "--base-directory=/var/lib/comfyui"
  "--database-url=sqlite:////var/lib/comfyui/user/comfyui.db"
  …
];

preStart = ''
  for d in custom_nodes input output models; do
    if [[ ! -d /var/lib/comfyui/$d ]]; then …
'';
```

ComfyUI's state is mostly multi-GB checkpoints that users add and remove by hand. Pinning it to `/var/lib` means it cannot be put on a separate disk, and the obvious workaround does not work either: `extraArgs` is a merged list, and the module's own definition lands *after* a user's, so a second `--base-directory` is silently ignored by argparse — the setting appears to be accepted and has no effect.

Relocating it downstream currently takes a bind mount over the state directory plus `mkForce` on `User`/`Group`, because `ProtectHome = "tmpfs"` and `ProtectSystem = "strict"` (correctly) keep the unit out of any other path.

## Steps to reproduce

1. Enable the module and try to point it elsewhere:

   ```nix
   services.comfyui = {
     enable = true;
     extraArgs = [ "--base-directory=/srv/comfyui" ];
   };
   ```

2. `systemctl cat comfyui` — both flags are on the command line, the module's last:

   ```
   ExecStart=…/bin/comfyui '--base-directory=/srv/comfyui' '--base-directory=/var/lib/comfyui' …
   ```

3. The service starts and uses `/var/lib/comfyui`. `/srv/comfyui` is never touched.

## Expected behaviour

A `services.comfyui.dataDir` option (defaulting to `/var/lib/comfyui`) that feeds `--base-directory`, `--database-url`, `preStart` and `users.users.comfyui.home`, with `StateDirectory` kept for the default and `ReadWritePaths` plus a tmpfiles rule used when it is set elsewhere.

Failing that, the module should at least not accept a `--base-directory` in `extraArgs` that it then overrides.

## Additional context

#550095 adds `models`, `customNodes`, `extraPackages` and `acceleration` to the same module. It solves the declarative half of the models problem and is a good change, but it does not make the location configurable — a build-time-fetched model still lands under `/var/lib/comfyui`.

I am happy to open a PR for `dataDir` if the approach above sounds right, and would rebase it on #550095 rather than race it.

## System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.44, NixOS, 26.11 (Zokor), 26.11.20260813.0e251e2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
```

## Notify maintainers

@caniko @SuperSandro2000

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

*Assisted-by: Claude Code (claude-opus-5). The commands above were run on my own machine and I have reviewed the report.*

---
GitHub: https://github.com/NixOS/nixpkgs/issues/552971
