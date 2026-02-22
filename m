From: "iivusly" <52052910+iivusly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatterino2: properly place macos application
Date: Sun, 22 Feb 2026 03:37:33 +0000
Message-ID: <492931.patch.9e5a5bd09cd6@nixpkgs.nixlore.dev>
In-Reply-To: <492931@nixpkgs.nixlore.dev>
References: <492931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492931/commits/9e5a5bd09cd6eeb4cdb9a8f93d75c0199e9f7ac5
X-GitHub-Login: iivusly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/by-name/ch/chatterino2/common.nix

Co-authored-by: Marie <me@nycode.dev>
---
 pkgs/by-name/ch/chatterino2/common.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ch/chatterino2/common.nix b/pkgs/by-name/ch/chatterino2/common.nix
index e9f0c519bbc2..665866ba3508 100644
--- a/pkgs/by-name/ch/chatterino2/common.nix
+++ b/pkgs/by-name/ch/chatterino2/common.nix
@@ -56,7 +56,11 @@ stdenv.mkDerivation {
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p "$out/Applications"
-    mv bin/chatterino.app "$out/Applications/"
+    mkdir -p $out/Applications
+    mv $out/bin/chatterino.app $out/Applications
+  '';
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ln -s $out/Applications/chatterino.app/Contents/MacOS/chatterino $out/bin/chatterino
   '';
 }
