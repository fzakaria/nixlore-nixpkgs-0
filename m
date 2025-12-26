From: "zack kourouma" <zack@kourouma.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ivpn-service: Change replace to replace-fail
Date: Fri, 26 Dec 2025 16:26:17 +0000
Message-ID: <474377.patch.e736682370ea@nixpkgs.nixlore.dev>
In-Reply-To: <474377@nixpkgs.nixlore.dev>
References: <474377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474377/commits/e736682370ea9fe38a682f09f2547c5c9f69fdc7
X-GitHub-Login: zkourouma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iv/ivpn-service/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix
index a6bb69d11c8a..81d3793454d9 100644
--- a/pkgs/by-name/iv/ivpn-service/package.nix
+++ b/pkgs/by-name/iv/ivpn-service/package.nix
@@ -38,24 +38,24 @@ buildGoModule (finalAttrs: {
 
   postPatch = ''
     substituteInPlace daemon/service/platform/platform_linux.go \
-      --replace 'openVpnBinaryPath = "/usr/sbin/openvpn"' \
+      --replace-fail 'openVpnBinaryPath = "/usr/sbin/openvpn"' \
       'openVpnBinaryPath = "${openvpn}/bin/openvpn"' \
-      --replace 'routeCommand = "/sbin/ip route"' \
+      --replace-fail 'routeCommand = "/sbin/ip route"' \
       'routeCommand = "${iproute2}/bin/ip route"'
 
     substituteInPlace daemon/netinfo/netinfo_linux.go \
-      --replace 'retErr := shell.ExecAndProcessOutput(log, outParse, "", "/sbin/ip", "route")' \
+      --replace-fail 'retErr := shell.ExecAndProcessOutput(log, outParse, "", "/sbin/ip", "route")' \
       'retErr := shell.ExecAndProcessOutput(log, outParse, "", "${iproute2}/bin/ip", "route")'
 
     substituteInPlace daemon/service/platform/platform_linux_release.go \
-      --replace 'installDir := "/opt/ivpn"' "installDir := \"$out\"" \
-      --replace 'obfsproxyStartScript = path.Join(installDir, "obfsproxy/obfs4proxy")' \
+      --replace-fail 'installDir := "/opt/ivpn"' "installDir := \"$out\"" \
+      --replace-fail 'obfsproxyStartScript = path.Join(installDir, "obfsproxy/obfs4proxy")' \
       'obfsproxyStartScript = "${lib.getExe obfs4}"' \
-      --replace 'wgBinaryPath = path.Join(installDir, "wireguard-tools/wg-quick")' \
+      --replace-fail 'wgBinaryPath = path.Join(installDir, "wireguard-tools/wg-quick")' \
       'wgBinaryPath = "${wireguard-tools}/bin/wg-quick"' \
-      --replace 'wgToolBinaryPath = path.Join(installDir, "wireguard-tools/wg")' \
+      --replace-fail 'wgToolBinaryPath = path.Join(installDir, "wireguard-tools/wg")' \
       'wgToolBinaryPath = "${wireguard-tools}/bin/wg"' \
-      --replace 'dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")' \
+      --replace-fail 'dnscryptproxyBinPath = path.Join(installDir, "dnscrypt-proxy/dnscrypt-proxy")' \
       'dnscryptproxyBinPath = "${dnscrypt-proxy}/bin/dnscrypt-proxy"' \
       --replace-fail 'v2rayBinaryPath = path.Join(installDir, "v2ray/v2ray")' \
       'v2rayBinaryPath = "${v2ray}/bin/v2ray"'
