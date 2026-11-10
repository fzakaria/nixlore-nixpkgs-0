From: "pwall2222" <pwall2222@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/cloudflared: ingress can't match same hostname on different paths
Date: Tue, 10 Nov 2026 12:33:10 +0000
Message-ID: <586070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586070
X-GitHub-Login: pwall2222
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I wanna match "example.com" to one static site like "http://localhost:80" and "example.com/api/v1/websocket" to "http://localhost:3000" it is impossible to configure it through the nixos config.
To be able to achieve this `services.cloudflared.tunnels.<name>.ingress` should be a list of submodules instead of a set, and the key should be transformed to a submodule key.

[Ingress documentation](https://developers.cloudflare.com/cloudflare-one/networks/connectors/cloudflare-tunnel/do-more-with-tunnels/local-management/configuration-file/#how-traffic-is-matched)

## Code
https://github.com/NixOS/nixpkgs/blob/ac588ef1c914865dad517b337ea0eb9694a4021c/nixos/modules/services/networking/cloudflared.nix#L253-L258
https://github.com/NixOS/nixpkgs/blob/ac588ef1c914865dad517b337ea0eb9694a4021c/nixos/modules/services/networking/cloudflared.nix#L356-L360

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586070
