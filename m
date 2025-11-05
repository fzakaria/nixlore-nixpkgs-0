From: "Morgan Helton" <mhelton@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] colima: use pkill from nixpkgs
Date: Wed, 05 Nov 2025 20:57:51 +0000
Message-ID: <458941.patch.cca6685c174c@nixpkgs.nixlore.dev>
In-Reply-To: <458941@nixpkgs.nixlore.dev>
References: <458941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458941/commits/cca6685c174cb475db123d7330aa2d18053788ac
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colima/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/co/colima/package.nix b/pkgs/by-name/co/colima/package.nix
index 5ab0b0f2fee5..4472f497c25d 100644
--- a/pkgs/by-name/co/colima/package.nix
+++ b/pkgs/by-name/co/colima/package.nix
@@ -7,6 +7,7 @@
   installShellFiles,
   lima,
   makeWrapper,
+  procps,
   qemu,
   testers,
   colima,
@@ -43,6 +44,14 @@ buildGoModule rec {
 
   env.CGO_ENABLED = 1;
 
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    substituteInPlace cmd/daemon/daemon.go \
+      --replace-fail '/usr/bin/pkill' '${lib.getExe' procps "pkill"}'
+
+    substituteInPlace daemon/process/vmnet/vmnet.go \
+      --replace-fail '/usr/bin/pkill' '${lib.getExe' procps "pkill"}'
+  '';
+
   preConfigure = ''
     ldflags="-s -w -X github.com/abiosoft/colima/config.appVersion=${version} \
     -X github.com/abiosoft/colima/config.revision=$(cat .git-revision)"
