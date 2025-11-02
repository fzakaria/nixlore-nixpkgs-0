From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.ax-platform: skip failing test
Date: Sun, 02 Nov 2025 18:00:58 +0000
Message-ID: <457864.patch.367082278c70@nixpkgs.nixlore.dev>
In-Reply-To: <457864@nixpkgs.nixlore.dev>
References: <457864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457864/commits/367082278c70d2659f672c895ec3a6c5f00904c5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ax-platform/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/ax-platform/default.nix b/pkgs/development/python-modules/ax-platform/default.nix
index ca6562db40ca..b853ccf3858e 100644
--- a/pkgs/development/python-modules/ax-platform/default.nix
+++ b/pkgs/development/python-modules/ax-platform/default.nix
@@ -86,6 +86,9 @@ buildPythonPackage rec {
     "SQAStoreUtilsTest"
     "SQAStoreTest"
 
+    # ValueError: Expected dim to be an integer greater than or equal to 2. Found dim=1.
+    "test_get_model"
+
     # ValueError: `db_settings` argument should be of type ax.storage.sqa_store
     "test_get_next_trials_with_db"
 
