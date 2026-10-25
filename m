From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ggshield: 1.54.0 -> 1.56.0
Date: Sun, 25 Oct 2026 12:06:37 +0000
Message-ID: <578775.patch.8ef672a5a86b@nixpkgs.nixlore.dev>
In-Reply-To: <578775@nixpkgs.nixlore.dev>
References: <578775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578775/commits/8ef672a5a86b718693e36f82edfc4b0f6e47d69c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GitGuardian/ggshield/blob/v1.56.0/CHANGELOG.md
---
 pkgs/by-name/gg/ggshield/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
index db4f98aacf71..f82ff2f16394 100644
--- a/pkgs/by-name/gg/ggshield/package.nix
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -8,16 +8,21 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ggshield";
-  version = "1.54.0";
+  version = "1.56.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8U8kY8IiYM1NXL30cRHrh3Sy5UWIiS8eATKhiugHVik=";
+    hash = "sha256-jkrhV1skdS56+L5OPbWvTFuPvhi90l0FZc0w3rvZnBo=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling==1.32.0" "hatchling"
+  '';
+
   pythonRelaxDeps = true;
 
   build-system = with python3.pkgs; [ hatchling ];
@@ -41,6 +46,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     pyyaml
     requests
     rich
+    ruamel-yaml
     sigstore
     tomli
     tomlkit
