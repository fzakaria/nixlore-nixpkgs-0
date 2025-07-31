From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-ios: patch paths
Date: Thu, 31 Jul 2025 08:09:23 +0000
Message-ID: <429776.patch.e03feee6e00e@nixpkgs.nixlore.dev>
In-Reply-To: <429776@nixpkgs.nixlore.dev>
References: <429776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429776/commits/e03feee6e00e6867b243a1138565a4d841e1c2cf
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-ios/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/go/go-ios/package.nix b/pkgs/by-name/go/go-ios/package.nix
index 1d73a22ede69..7c23051c394a 100644
--- a/pkgs/by-name/go/go-ios/package.nix
+++ b/pkgs/by-name/go/go-ios/package.nix
@@ -5,6 +5,8 @@
   nix-update-script,
   pkg-config,
   libusb1,
+  iproute2,
+  net-tools,
 }:
 
 buildGoModule rec {
@@ -25,6 +27,14 @@ buildGoModule rec {
     "restapi"
   ];
 
+  postPatch = ''
+    substituteInPlace ncm/linux_commands.go \
+      --replace-fail "ip " "${lib.getExe' iproute2 "ip"} "
+
+    substituteInPlace ios/tunnel/tunnel.go \
+      --replace-fail "ifconfig" "${lib.getExe' net-tools "ifconfig"}"
+  '';
+
   nativeBuildInputs = [
     pkg-config
   ];
