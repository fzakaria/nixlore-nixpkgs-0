From: "eymeric" <hatchchien@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] sparrow: fix launcher module opens for nsmenufx
Date: Tue, 08 Sep 2026 02:20:21 +0000
Message-ID: <561128.patch.9a6718802b9c@nixpkgs.nixlore.dev>
In-Reply-To: <561128@nixpkgs.nixlore.dev>
References: <561128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561128/commits/9a6718802b9cd084522b9b03382896f18a427f30
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update the target module name from 'centerdevice.nsmenufx' to
'nsmenufx' in '--add-opens' options to resolve Java startup warnings.

Assisted-by: gemini-cli
(cherry picked from commit d9b2b9a7a5207e9513b561a347b130582c0eb207)
---
 pkgs/by-name/sp/sparrow/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sp/sparrow/package.nix b/pkgs/by-name/sp/sparrow/package.nix
index e284225aea2f..24cf879001cb 100644
--- a/pkgs/by-name/sp/sparrow/package.nix
+++ b/pkgs/by-name/sp/sparrow/package.nix
@@ -110,11 +110,11 @@ let
       --add-opens=javafx.controls/javafx.scene.control.cell=com.sparrowwallet.sparrow
       --add-opens=org.controlsfx.controls/impl.org.controlsfx.skin=com.sparrowwallet.sparrow
       --add-opens=org.controlsfx.controls/impl.org.controlsfx.skin=javafx.fxml
-      --add-opens=javafx.graphics/com.sun.javafx.tk=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.javafx.tk.quantum=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.glass.ui=centerdevice.nsmenufx
-      --add-opens=javafx.controls/com.sun.javafx.scene.control=centerdevice.nsmenufx
-      --add-opens=javafx.graphics/com.sun.javafx.menu=centerdevice.nsmenufx
+      --add-opens=javafx.graphics/com.sun.javafx.tk=nsmenufx
+      --add-opens=javafx.graphics/com.sun.javafx.tk.quantum=nsmenufx
+      --add-opens=javafx.graphics/com.sun.glass.ui=nsmenufx
+      --add-opens=javafx.controls/com.sun.javafx.scene.control=nsmenufx
+      --add-opens=javafx.graphics/com.sun.javafx.menu=nsmenufx
       --add-opens=javafx.graphics/com.sun.glass.ui=com.sparrowwallet.sparrow
       --add-opens=javafx.graphics/javafx.scene.input=com.sparrowwallet.sparrow
       --add-opens=javafx.graphics/com.sun.javafx.application=com.sparrowwallet.sparrow
