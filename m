From: "David Warde-Farley" <dwf@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vobsub2srt: fix missing tesseract data
Date: Thu, 28 Aug 2025 20:13:34 +0000
Message-ID: <438014.patch.18b49680ef73@nixpkgs.nixlore.dev>
In-Reply-To: <438014@nixpkgs.nixlore.dev>
References: <438014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438014/commits/18b49680ef7321d7797cce68eeea9f966fc31780
X-GitHub-Login: dwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #428887.
---
 pkgs/by-name/vo/vobsub2srt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vo/vobsub2srt/package.nix b/pkgs/by-name/vo/vobsub2srt/package.nix
index 71ec2ceb2d68..110d52817970 100644
--- a/pkgs/by-name/vo/vobsub2srt/package.nix
+++ b/pkgs/by-name/vo/vobsub2srt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   libtiff,
+  makeWrapper,
   pkg-config,
   tesseract3,
 }:
@@ -24,9 +25,13 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     cmake
     pkg-config
+    makeWrapper
   ];
   buildInputs = [ libtiff ];
   propagatedBuildInputs = [ tesseract3 ];
+  postInstall = ''
+    wrapProgram $out/bin/vobsub2srt --add-flags "--tesseract-data ${tesseract3}/share/tessdata"
+  '';
 
   meta = {
     homepage = "https://github.com/ruediger/VobSub2SRT";
