From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] breads-ad: drop
Date: Sun, 21 Dec 2025 04:10:23 +0000
Message-ID: <472873.patch.1bb44d5541c1@nixpkgs.nixlore.dev>
In-Reply-To: <472873@nixpkgs.nixlore.dev>
References: <472873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472873/commits/1bb44d5541c184f6463cb26b8101717b74e145fc
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/breads-ad/package.nix | 40 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/br/breads-ad/package.nix

diff --git a/pkgs/by-name/br/breads-ad/package.nix b/pkgs/by-name/br/breads-ad/package.nix
deleted file mode 100644
index 2f797fb130ba..000000000000
--- a/pkgs/by-name/br/breads-ad/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "breads-ad";
-  version = "1.2.4-unstable-2024-05-27";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "oppsec";
-    repo = "breads";
-    rev = "bdfc8b5f0357a34847767505ddc98734ca3b491f";
-    hash = "sha256-U1q15D59N55qBf4NVOpe5RpQjlE1ye2TNNIZf2IZV3U=";
-  };
-
-  pythonRelaxDeps = [ "ldap3" ];
-
-  build-system = with python3.pkgs; [ setuptools ];
-
-  dependencies = with python3.pkgs; [
-    impacket
-    ldap3
-    rich
-  ];
-
-  # Project has no tests
-  doCheck = false;
-
-  meta = {
-    description = "Tool to evaluate Active Directory Security";
-    homepage = "https://github.com/oppsec/breads";
-    changelog = "https://github.com/oppsec/breads/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "breads-ad";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50ebf60ae40f..2c249848937e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -369,6 +369,7 @@ mapAliases {
   botan2 = throw "botan2 has been removed as it is EOL"; # Added 2025-10-20
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   brasero-original = throw "'brasero-original' has been renamed to/replaced by 'brasero-unwrapped'"; # Converted to throw 2025-10-27
+  breads-ad = throw "'breads-ad' has been removed because its source is no longer available"; # Added 2025-12-20
   break-time = throw "'break-time' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
   breath-theme = throw "'breath-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   brogue = warnAlias "Use 'brogue-ce' instead of 'brogue' for updated releases" brogue-ce; # Added 2025-10-04
