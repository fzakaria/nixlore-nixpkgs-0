From: "MiSawa" <MiSawa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stop `cat`ting `services.tailscale.authKeyFile`
Date: Fri, 09 Oct 2026 15:12:09 +0000
Message-ID: <572160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572160
X-GitHub-Login: MiSawa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `services.tailscale.authKeyFile` was non-null, `tailscaled-autoconnect` systemd service will be created to log into tailscale with the given key. The service then calls `tailscale up` with the key as the argument using `cat`.
https://github.com/NixOS/nixpkgs/blob/e7439b6b14ad3cc35d05608ebca9bce01a25f5f8/nixos/modules/services/networking/tailscale.nix#L218

This is not ideal; it is exposed to `ps`, and will be logged when something went wrong, like

```
Oct 09 23:26:17 XXXXX systemd[1]: Starting tailscaled-autoconnect.service...
Oct 09 23:26:17 XXXXX tailscaled-autoconnect-start[222413]: Server needs authentication, sending auth key
Oct 09 23:26:17 XXXXX tailscaled-autoconnect-start[222439]: Error: changing settings via 'tailscale up' requires mentioning all
Oct 09 23:26:17 XXXXX tailscaled-autoconnect-start[222439]: non-default flags. To proceed, either re-run your command with --reset or
Oct 09 23:26:17 XXXXX tailscaled-autoconnect-start[222439]: use the command below to explicitly mention the current value of
Oct 09 23:26:17 XXXXX tailscaled-autoconnect-start[222439]: all non-default settings:
Oct 09 23:26:17 XXXXX tailscaled-autoconnect-start[222439]:         tailscale up --auth-key=tskey-auth-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX --accept-dns=false
Oct 09 23:26:17 XXXXX systemd[1]: tailscaled-autoconnect.service: Main process exited, code=exited, status=1/FAILURE
Oct 09 23:26:17 XXXXX systemd[1]: tailscaled-autoconnect.service: Failed with result 'exit-code'.
Oct 09 23:26:17 XXXXX systemd[1]: Failed to start tailscaled-autoconnect.service.
```

. `tailscale up -h` says

```
  --auth-key value
    	node authorization key; if it begins with "file:", then it's a path to a file containing the authkey
```
. We can probably do
```
tailscale up --auth-key "file:${cfg.authKeyFile}${params}" ${escapeShellArgs cfg.extraUpFlags}
```
instead.
    
@mbaillie @mfrw

---
GitHub: https://github.com/NixOS/nixpkgs/issues/572160
