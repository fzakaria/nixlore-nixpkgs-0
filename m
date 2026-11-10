From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] amazon-ec2-utils: remove unneeded runtime dependencies
Date: Tue, 10 Nov 2026 09:32:48 +0000
Message-ID: <586018.patch.de939965aec2@nixpkgs.nixlore.dev>
In-Reply-To: <586018@nixpkgs.nixlore.dev>
References: <586018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586018/commits/de939965aec215669e266b72471e74be5b959ece
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ec2nvme-nsid has used only bash built-ins since 2.2.0, and
ec2udev-vbd only needs grep and sed, so neither needs coreutils.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/am/amazon-ec2-utils/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/am/amazon-ec2-utils/package.nix b/pkgs/by-name/am/amazon-ec2-utils/package.nix
index 68cad3a49030..b64a4a4e5062 100644
--- a/pkgs/by-name/am/amazon-ec2-utils/package.nix
+++ b/pkgs/by-name/am/amazon-ec2-utils/package.nix
@@ -58,17 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
         ]
       }
 
-    wrapProgram $out/bin/ec2nvme-nsid \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          coreutils
-        ]
-      }
-
     wrapProgram $out/bin/ec2udev-vbd \
       --prefix PATH : ${
         lib.makeBinPath [
-          coreutils
           gnugrep
           gnused
         ]
