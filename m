From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sat, 20 Dec 2025 19:50:12 +0000
Message-ID: <472797.patch.b4c8350fb327@nixpkgs.nixlore.dev>
In-Reply-To: <472797@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797/commits/b4c8350fb327f76ded8e84970119d79acdc2fdbc
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mop/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
index 25b353d5f3ad..b755479797d8 100644
--- a/pkgs/by-name/mo/mop/package.nix
+++ b/pkgs/by-name/mo/mop/package.nix
@@ -4,25 +4,25 @@
   fetchFromGitHub,
 }:
 
-buildGoModule rec {
+buildGoModule {
   pname = "mop";
-  version = "1.0.0";
+  version = "0-unstable-2025-12-20";
 
   src = fetchFromGitHub {
     owner = "mop-tracker";
     repo = "mop";
-    rev = "v${version}";
-    sha256 = "sha256-oe8RG8E7xcp3ZqdDXYvpOVF3AfeSBFMherHD1YYFE/M=";
+    rev = "64f37500a195d9c4e01eb3a97199b00515e9fd7a";
+    hash = "sha256-j6+bzWfYTBMjgJbyd6JQno2eFTUGHYAv8c4x1Ocp878=";
   };
 
-  vendorHash = "sha256-kLQH7mMmBSsS9av+KnnEuBwiH6hzBOSozrn+1X+8774=";
+  vendorHash = "sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=";
 
-  preConfigure = ''
-    for i in *.go **/*.go; do
-        substituteInPlace $i --replace michaeldv/termbox-go nsf/termbox-go
-    done
-    substituteInPlace Makefile --replace mop/cmd mop/mop
-    mv cmd mop
+  postPatch = ''
+    # unsafe.Slice requires go1.17 or later
+    substituteInPlace go.mod --replace-fail 'go 1.15' 'go 1.17'
+    # go says: github.com/rivo/uniseg@v0.2.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
+    # so need to explicitly require it
+    echo 'require github.com/rivo/uniseg v0.2.0' >> go.mod
   '';
 
   meta = {
