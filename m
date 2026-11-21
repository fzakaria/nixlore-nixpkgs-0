From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/tailscale: use daemon configuration file
Date: Sat, 21 Nov 2026 02:31:10 +0000
Message-ID: <591129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/591129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rather than using a separate `tailscale-set.service` to run `tailscale set ...` we should pass the `--config` flag to `tailscaled` to configure it.
This would probably also solve the following problem documented in the NixOS module:
> Tailscale settings are persistent. If you previously set a port and now want to disable it, set this to `""`, or run {command}`tailscale set --relay-server-port=""` manually.

Note that configuration file support is in alpha. It is documented on https://tailscale.com/docs/reference/tailscaled/tailscaled-config-file.

cc @martinbaillie @06kellyjac @mfrw @philiptaron @pyrox0 @ryan4yin @ljxfstorm

---
GitHub: https://github.com/NixOS/nixpkgs/issues/591129
