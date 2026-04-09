From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commitlint: 20.5.0 -> 20.5.1
Date: Thu, 09 Apr 2026 12:15:57 +0000
Message-ID: <508308.patch.ef84088a7b4d@nixpkgs.nixlore.dev>
In-Reply-To: <508308@nixpkgs.nixlore.dev>
References: <508308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508308/commits/ef84088a7b4d6894dd678c460bcee6ab2a94893a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commitlint/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/commitlint/package.nix b/pkgs/by-name/co/commitlint/package.nix
index 69ecc739f60f..2f201f80995b 100644
--- a/pkgs/by-name/co/commitlint/package.nix
+++ b/pkgs/by-name/co/commitlint/package.nix
@@ -12,18 +12,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "commitlint";
-  version = "20.5.0";
+  version = "20.5.1";
 
   src = fetchFromGitHub {
     owner = "conventional-changelog";
     repo = "commitlint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AVc3uToQ3hvpesWkhIdYfvawoIJmDW+T5pHonujaL/s=";
+    hash = "sha256-kOZym07WOcUszUxYWy10+08+wjsPQ8FdiJdyJOUXOgk=";
   };
 
   yarnOfflineCache = fetchYarnDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-SOUweX/dvA67E6Vjpq3WLITbh6bevErV0wGZgWQ3U7o=";
+    hash = "sha256-oo0KWaDCQhZ7xWvKcfqi5QySb7Hq1C0CH037/8V60yU=";
   };
 
   nativeBuildInputs = [
@@ -32,6 +32,13 @@ stdenv.mkDerivation (finalAttrs: {
     makeBinaryWrapper
   ];
 
+  postPatch = ''
+    # Patch the CLI manifest to 20.5.1 so commitlint --version reports the correct version.
+    # Keep this intentionally specific so the next update fails and can drop this patch.
+    substituteInPlace @commitlint/cli/package.json \
+      --replace-fail '"version": "20.5.0"' '"version": "20.5.1"'
+  '';
+
   buildPhase = ''
     runHook preBuild
 
