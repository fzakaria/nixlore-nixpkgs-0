From: "Cathal Mullan" <contact@cathal.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valeStyles.redhat: init at 664
Date: Wed, 15 Jul 2026 23:00:35 +0000
Message-ID: <542395.patch.9a6f19fbdb20@nixpkgs.nixlore.dev>
In-Reply-To: <542395@nixpkgs.nixlore.dev>
References: <542395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542395/commits/9a6f19fbdb203a9a11097f6cfd2c133da75093f5
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vale/styles.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
index 5c2264809fdf..51967c40e659 100644
--- a/pkgs/by-name/va/vale/styles.nix
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -140,6 +140,23 @@ in
     };
   };
 
+  redhat = buildStyle rec {
+    name = "RedHat";
+    version = "664";
+    src = fetchFromGitHub {
+      owner = "redhat-documentation";
+      repo = "vale-at-red-hat";
+      rev = "v${version}";
+      hash = "sha256-MVC/OJctGo5SYKkrMatNDXCfVgM/KcckHUB70STj3zw=";
+    };
+    stylePath = ".vale/styles/RedHat";
+    meta = {
+      description = "Vale-compatible implementation of the Red Hat documentation style guide";
+      homepage = "https://github.com/redhat-documentation/vale-at-red-hat";
+      license = lib.licenses.mit;
+    };
+  };
+
   write-good = buildStyle rec {
     name = "write-good";
     version = "0.4.1";
