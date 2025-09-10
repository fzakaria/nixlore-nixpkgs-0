From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tiv: 1.1.1 -> 1.2.1
Date: Wed, 10 Sep 2025 12:45:20 +0000
Message-ID: <441755.patch.08b4d4936d56@nixpkgs.nixlore.dev>
In-Reply-To: <441755@nixpkgs.nixlore.dev>
References: <441755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441755/commits/08b4d4936d5678dc84fbc9dc839eb0bccd29283a
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/stefanhaustein/TerminalImageViewer/compare/v1.1.1...v1.2.1
---
 pkgs/by-name/ti/tiv/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ti/tiv/package.nix b/pkgs/by-name/ti/tiv/package.nix
index b2347948d2e8..4ee9ff92a54f 100644
--- a/pkgs/by-name/ti/tiv/package.nix
+++ b/pkgs/by-name/ti/tiv/package.nix
@@ -8,23 +8,23 @@
 
 stdenv.mkDerivation rec {
   pname = "tiv";
-  version = "1.1.1";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "stefanhaustein";
     repo = "TerminalImageViewer";
-    rev = "v${version}";
-    sha256 = "sha256-mCgybL4af19zqECN1pBV+WnxMq2ZtlK5GDTQO3u9CK0=";
+    tag = "v${version}";
+    hash = "sha256-xuJpl/tGWlyo8aKKy0yYzGladLs3ayKcRCodDNyZI9w=";
   };
 
+  sourceRoot = "${src.name}/src";
+
   nativeBuildInputs = [ makeWrapper ];
 
   buildInputs = [ imagemagick ];
 
   makeFlags = [ "prefix=$(out)" ];
 
-  preConfigure = "cd src/main/cpp";
-
   postFixup = ''
     wrapProgram $out/bin/tiv \
       --prefix PATH : ${lib.makeBinPath [ imagemagick ]}
