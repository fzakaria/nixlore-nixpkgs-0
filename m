From: "L.Kamadadze" <lasha@kamadadze.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automaticcomponenttoolkit: 1.6.0 -> 1.6.0-unstable-2023-09-04
Date: Fri, 06 Nov 2026 13:13:19 +0000
Message-ID: <584007.patch.ffe57f781178@nixpkgs.nixlore.dev>
In-Reply-To: <584007@nixpkgs.nixlore.dev>
References: <584007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584007/commits/ffe57f78117830055a5fc2df69e8f86b1783496a
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move to buildGoModule, which needs the go.mod that only exists after the
v1.6.0 tag. The code is otherwise still 1.6.0, and it reports that version.

The hand-written go build left the Go path in the binary, which kept the Go
toolchain in the closure. buildGoModule passes -trimpath, so the closure goes
from 262 MiB to 5.9 MiB.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../au/automaticcomponenttoolkit/package.nix  | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/au/automaticcomponenttoolkit/package.nix b/pkgs/by-name/au/automaticcomponenttoolkit/package.nix
index f007eddb4da2..8c2d4bafebaa 100644
--- a/pkgs/by-name/au/automaticcomponenttoolkit/package.nix
+++ b/pkgs/by-name/au/automaticcomponenttoolkit/package.nix
@@ -1,34 +1,27 @@
 {
-  stdenv,
   lib,
+  buildGoModule,
   fetchFromGitHub,
-  go,
-  writableTmpDirAsHomeHook,
 }:
 
-stdenv.mkDerivation (finalAttrs: {
+buildGoModule {
   pname = "AutomaticComponentToolkit";
-  version = "1.6.0";
+  version = "1.6.0-unstable-2023-09-04";
 
+  # go.mod only exists after the v1.6.0 tag
   src = fetchFromGitHub {
     owner = "Autodesk";
     repo = "AutomaticComponentToolkit";
-    rev = "v${finalAttrs.version}";
-    sha256 = "1r0sbw82cf9dbcj3vgnbd4sc1lklzvijic2z5wgkvs21azcm0yzh";
+    rev = "33422936d34156d0d683e8ab363a8e10b14491c6";
+    hash = "sha256-dyu0MOrJbcf6rDYLSkZsDgHEmZPkdGwVCaDc6pSXARo=";
   };
 
-  nativeBuildInputs = [
-    go
-    writableTmpDirAsHomeHook
-  ];
+  vendorHash = null;
 
-  buildPhase = ''
-    cd Source
-    go build -o act *.go
-  '';
+  subPackages = [ "Source" ];
 
-  installPhase = ''
-    install -Dm0755 act $out/bin/act
+  postInstall = ''
+    mv $out/bin/Source $out/bin/act
   '';
 
   meta = {
@@ -39,4 +32,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-})
+}
