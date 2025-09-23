From: =?utf-8?q?Anselm_Sch=C3=BCler?= <mail@anselmschueler.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode/extensions/update_installed_exts.sh: remove --retry; this is incompatible with --fail
Date: Tue, 23 Sep 2025 09:15:45 +0000
Message-ID: <445468.patch.9d2a473ce926@nixpkgs.nixlore.dev>
In-Reply-To: <445468@nixpkgs.nixlore.dev>
References: <445468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445468/commits/9d2a473ce92613001bcded5ee386f5b0f2db5a59
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/update_installed_exts.sh           | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
index dc4115716914..6401fd12296f 100755
--- a/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
+++ b/pkgs/applications/editors/vscode/extensions/update_installed_exts.sh
@@ -43,7 +43,6 @@ function get_vsixpkg() {
     # --fail is needed to treat 404 as an actual error instead of downloading the 404 error itself
     curl \
         --silent --show-error \
-        --retry 3 \
         --fail \
         -X GET \
         -o "$EXTTMP/$N.zip" "$URL" \
