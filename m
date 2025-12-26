From: "zack kourouma" <zack@kourouma.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ivpn-service: Add v2ray binary install path
Date: Fri, 26 Dec 2025 16:26:16 +0000
Message-ID: <474377.patch.3e4df4ad2a27@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377/commits/3e4df4ad2a2726c887e679b3db6f0c14e31bee3e
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index 98db81a7c214..a6bb69d11c8a 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -9,6 +9,7 @@
   obfs4,
   iproute2,
   dnscrypt-proxy,
+  v2ray,
   iptables,
   gawk,
   util-linux,
@@ -55,7 +56,9 @@ buildGoModule (finalAttrs: {
       --replace 'wgToolBinaryPath = path.Join(installDir, "wireguard-tools/wg")' \
       'wgToolBinaryPath = "${wireguard-tools}/bin/wg"' \
       --replace 'dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")' \
-      'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"'
+      'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"' \
+      --replace-fail 'v2rayBinaryPath = path.Join(installDir, "v2ray/v2ray")' \
+      'v2rayBinaryPath = "${v2ray}/bin/v2ray"'
   '';
 
   ldflags = [
