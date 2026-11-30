From: "mkrzywonski" <mkrzywonski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.krdp: all logins fail on nixos-26.05 with FreeRDP 3.33 ("Could not find user in SAM database")
Date: Mon, 30 Nov 2026 16:26:31 +0000
Message-ID: <595653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595653
X-GitHub-Login: mkrzywonski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On `nixos-26.05`, KRDP (`kdePackages.krdp` 6.6.6) rejects every RDP login. FreeRDP 3.32+ enables `FreeRDP_ExtSecurity` by default, and KRDP 6.6 only turns NLA off, so clients negotiate `PROTOCOL_HYBRID_EX`. Authentication then goes through CredSSP/NTLM against a SAM file that KRDP never writes, and every username fails:
```
[ERROR][com.winpr.sspi.NTLM] - [ntlm_fetch_ntlm_v2_hash]: Error: Could not find user in SAM database
[ERROR][com.freerdp.core.auth] - [credssp_auth_authenticate]: AcceptSecurityContext status SEC_E_NO_CREDENTIALS [0x8009030e]
[ERROR][com.freerdp.core.transport] - [transport_accept_nla]: client authentication failure
```
With FreeRDP debug logging, the server advertises `NLA:0 EXT:1 TLS:1` and negotiates `EXT:1`. Both Windows `mstsc` and `xfreerdp` hit this. A client forced to TLS (`xfreerdp /sec:tls`) authenticates fine.

Upstream fixed this for Plasma 6.7 and 6.8 but did not backport it to the 6.6 branch, whose last release is v6.6.7:

- https://invent.kde.org/plasma/krdp/-/merge_requests/248 "Fix authentication with FreeRDP 3.32" (4eb3dff7733eddad84ea71da510cb77f5b4a3ae2), cherry-picked to Plasma/6.7 (!253) and Plasma/6.8 (!249)
- https://invent.kde.org/plasma/krdp/-/merge_requests/251 "Fix Windows RDP client (mstsc) connection and authentication" (095f6ea5e07f6e803b23bb087a92b8da52b33ca0)

nixos-26.05 pairs Plasma 6.6 with FreeRDP 3.33 (now 3.33.1), so KRDP is unusable there as shipped.

### Steps to reproduce

1. On nixos-26.05 with Plasma 6, configure a user and password in System Settings → Remote Desktop and start the server.
2. Connect with `xfreerdp /v:<host> /u:<user>` (default security settings) or Windows Remote Desktop Connection.
3. Login fails, and the user journal for `app-org.kde.krdpserver.service` shows the errors above.

### Expected behaviour

Login succeeds with the configured KRDP user and password.

### Suggested fix

Backport upstream !248 (and probably !251) to `kdePackages.krdp` on release-26.05. As a minimal local workaround, I'm using an overlay that adds this line after the existing `FreeRDP_NlaSecurity` call in `src/RdpConnection.cpp`; it works with both mstsc and xfreerdp:
```cpp
freerdp_settings_set_bool(settings, FreeRDP_ExtSecurity, false);
```
### Metadata

- nixpkgs: nixos-26.05 (f1e5c356f35d)
- kdePackages.krdp 6.6.6, freerdp 3.33.0, Plasma/KWin 6.6.6 (Wayland)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/595653
