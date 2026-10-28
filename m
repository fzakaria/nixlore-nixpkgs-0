From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/25] tailscale: add additional upstream units
Date: Wed, 28 Oct 2026 12:56:14 +0000
Message-ID: <580040.patch.36551ee20188@nixpkgs.nixlore.dev>
In-Reply-To: <580040@nixpkgs.nixlore.dev>
References: <580040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580040/commits/36551ee20188b9e5321b4d0e97f5bbaa72a7c8af
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the following systemd units from upstream:
- `tailscale-online.target`
- `tailscale-wait-online.service`

(cherry picked from commit 507784ea3accc8b61725a39aa36c702453a4e37e)
---
 pkgs/by-name/ta/tailscale/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
index 7382d9803d14..647e5867c18d 100644
--- a/pkgs/by-name/ta/tailscale/package.nix
+++ b/pkgs/by-name/ta/tailscale/package.nix
@@ -234,7 +234,8 @@ buildGoModule (finalAttrs: {
       } \
       --suffix PATH : ${lib.makeBinPath [ procps ]}
     sed -i -e "s#/usr/sbin#$out/bin#" -e "/^EnvironmentFile/d" ./cmd/tailscaled/tailscaled.service
-    install -D -m0444 -t $out/lib/systemd/system ./cmd/tailscaled/tailscaled.service
+    substituteInPlace ./cmd/tailscaled/tailscale-wait-online.service --replace-fail "/usr/bin" "$out/bin"
+    install -D -m0444 -t $out/lib/systemd/system ./cmd/tailscaled/{tailscaled.service,tailscale-online.target,tailscale-wait-online.service}
   ''
   + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     local INSTALL="$out/bin/tailscale"
