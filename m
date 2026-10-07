From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vmTools.runInLinuxImage: default diskImageFormat to qcow2
Date: Wed, 07 Oct 2026 22:16:19 +0000
Message-ID: <571522.patch.3e7ef6d302f9@nixpkgs.nixlore.dev>
In-Reply-To: <571522@nixpkgs.nixlore.dev>
References: <571522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571522/commits/3e7ef6d302f93f4f84306541ce8bec185c1685c1
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every image vmTools builds is qcow2, but leaving the attribute out
failed with "attribute 'diskImageFormat' missing" from inside vmTools.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/build-support/vm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 5ca69fa75138..13a5341d6b3f 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -519,7 +519,9 @@ let
           diskImage=$(pwd)/disk-image.qcow2
           origImage=${attrs.diskImage}
           if test -d "$origImage"; then origImage="$origImage/disk-image.qcow2"; fi
-          ${qemu}/bin/qemu-img create -F ${attrs.diskImageFormat} -b "$origImage" -f qcow2 $diskImage
+          ${qemu}/bin/qemu-img create -F ${
+            attrs.diskImageFormat or "qcow2"
+          } -b "$origImage" -f qcow2 $diskImage
         '';
 
         /*
