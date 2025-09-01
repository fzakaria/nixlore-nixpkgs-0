From: "tphanir" <phanirajtelukunta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 07:00:26 +0000
Message-ID: <439091.patch.ba2f3ecbeb8e@nixpkgs.nixlore.dev>
In-Reply-To: <439091@nixpkgs.nixlore.dev>
References: <439091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439091/commits/ba2f3ecbeb8ef183c17f56b7efa9c5feb8f09e2b
X-GitHub-Login: tphanir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  5 +++
 pkgs/development/libraries/pbc/default.nix | 40 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  4 +++
 3 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/libraries/pbc/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 72f86e2996c6..e049d18407ec 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -26186,6 +26186,11 @@
     githubId = 47905926;
     name = "toyboot4e";
   };
+	tphanir = {
+		github = "tphanir";
+		name = "phani";
+		githubId = 125972587;
+	};
   tpw_rules = {
     name = "Thomas Watson";
     email = "twatson52@icloud.com";
diff --git a/pkgs/development/libraries/pbc/default.nix b/pkgs/development/libraries/pbc/default.nix
new file mode 100644
index 000000000000..070ea4b178f0
--- /dev/null
+++ b/pkgs/development/libraries/pbc/default.nix
@@ -0,0 +1,40 @@
+{ 
+  lib,
+  stdenv, 
+  fetchurl, 
+  gmp, 
+  flex, 
+  bison 
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pbc";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://crypto.stanford.edu/pbc/files/${pname}-${version}.tar.gz";
+    sha256 = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
+  };
+
+  buildInputs = [ 
+    gmp
+  ];
+  nativeBuildInputs = [ 
+    bison 
+    flex 
+  ];
+
+  strictDeps = true;
+
+  LEX = "flex";
+  LEXLIB = "-lfl";
+  ac_cv_lib_fl_yywrap = "yes";
+
+  meta = with lib; {
+    description = "Pairing-based cryptography library by Stanford";
+    homepage = "https://crypto.stanford.edu/pbc/";
+    license = licenses.gpl2;
+    platforms = with platforms; unix;
+    maintainers = with maintainers; [ tphanir ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 14b2e04db764..45f02a6658ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15694,4 +15694,8 @@ with pkgs;
   davis = callPackage ../by-name/da/davis/package.nix {
     php = php83; # https://github.com/tchapi/davis/issues/195
   };
+	
+	pbc = callPackage ../development/libraries/pbc {
+	};
 }
+
