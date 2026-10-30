From: "Al Johri" <al.johri@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gam: 7.43.04 -> 7.48.28
Date: Fri, 30 Oct 2026 21:12:48 +0000
Message-ID: <581137.patch.6d5ee48b5751@nixpkgs.nixlore.dev>
In-Reply-To: <581137@nixpkgs.nixlore.dev>
References: <581137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581137/commits/6d5ee48b5751e93b10bb60bc2f1231357a31d23b
X-GitHub-Login: AlJohri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.48.28 is the last release before gam switched from httplib2 to
modern-httplib2, which nixpkgs does not package.

- Remove the hatchling<1.30.0 build-system pin.
- Upstream now pins every dependency with ==, so relax them.
- Use chardet again: chardet_5 only satisfied the old chardet==5.2.0 pin,
  and gam now pins 7.6.0.

Changelog: https://github.com/GAM-team/GAM/releases/tag/v7.48.28

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gam/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gam/package.nix b/pkgs/by-name/ga/gam/package.nix
index f41d7c0b4c70..38197a2a21e4 100644
--- a/pkgs/by-name/ga/gam/package.nix
+++ b/pkgs/by-name/ga/gam/package.nix
@@ -10,23 +10,31 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gam";
-  version = "7.43.04";
+  version = "7.48.28";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GAM-team";
     repo = "GAM";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-toAYDYkgBuhHaUbMnhSWPRDkhB5C/a0xQVMPTZj9xXM=";
+    hash = "sha256-/Em2XyYN/9e01SDvQrg5FnX0kd2lqChbO0n6d5MTpAM=";
   };
 
   build-system = [ python3.pkgs.hatchling ];
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "hatchling<1.30.0" "hatchling"
+  '';
+
+  # Upstream pins every dependency with ==.
+  pythonRelaxDeps = true;
+
   dependencies =
     with python3.pkgs;
     [
       arrow
-      chardet_5
+      chardet
       cryptography
       filelock
       google-api-python-client
