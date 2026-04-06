From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.great-tables: disable broken test on all platforms
Date: Mon, 06 Apr 2026 17:51:12 +0000
Message-ID: <507333.patch.0bc33d79e2ca@nixpkgs.nixlore.dev>
In-Reply-To: <507333@nixpkgs.nixlore.dev>
References: <507333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507333/commits/0bc33d79e2caecbf62c2c4b17e0efcdc9909503d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/great-tables/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
index 5df70362603e..c590251531e2 100644
--- a/pkgs/development/python-modules/great-tables/default.nix
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -83,8 +83,7 @@ buildPythonPackage rec {
     "test_save_custom_webdriver"
     "test_save_image_file"
     "test_save_non_png"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+
     # Fails due to added newline in HTML output
     # https://github.com/posit-dev/great-tables/issues/826
     "test_html_string_generated_inline_css"
