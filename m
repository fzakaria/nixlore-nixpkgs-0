From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode/extensions/update_installed_exts.sh: better comments
Date: Tue, 23 Sep 2025 09:15:44 +0000
Message-ID: <445468.patch.c0e8c005daf2@nixpkgs.nixlore.dev>
In-Reply-To: <445468@nixpkgs.nixlore.dev>
References: <445468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445468/commits/c0e8c005daf2cb4ae2e479fef2bec9aad4982bb2
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/update_installed_exts.sh        | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index d86b6019fab4..dc4115716914 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -39,8 +39,15 @@ function get_vsixpkg() {
 
     URL="https://$1.gallery.vsassets.io/_apis/public/gallery/publisher/$1/extension/$2/latest/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
 
-    # Quietly but delicately curl down the file, blowing up at the first sign of trouble.
-    curl --silent --show-error --retry 3 --fail -X GET -o "$EXTTMP/$N.zip" "$URL" || {
+    # Download the file. If curl exits from a signal, bail. If curl exits with its own status code, report the error and move on.
+    # --fail is needed to treat 404 as an actual error instead of downloading the 404 error itself
+    curl \
+        --silent --show-error \
+        --retry 3 \
+        --fail \
+        -X GET \
+        -o "$EXTTMP/$N.zip" "$URL" \
+    || {
         if (($? > 128))
         then exit $?
         fi
