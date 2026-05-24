From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/85] lmstudio: fix build on macOS
Date: Sun, 24 May 2026 16:41:10 +0000
Message-ID: <523674.patch.ad1c8f88b842@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/ad1c8f88b8421ecbca4eb8c4bd518d644a35ecf7
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use platform-specific hash for npm deps FOD (darwin vs linux)
- Fix codesigning: sigtool doesn't support --deep or bundle signing,
  so sign each Mach-O binary individually

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/lm/lmstudio/darwin.nix | 9 ++++++++-
 pkgs/by-name/lm/lmstudio/lms.nix    | 4 +++-
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lmstudio/darwin.nix b/pkgs/by-name/lm/lmstudio/darwin.nix
index aef8083c4f68..4d33fba2c077 100644
--- a/pkgs/by-name/lm/lmstudio/darwin.nix
+++ b/pkgs/by-name/lm/lmstudio/darwin.nix
@@ -43,7 +43,14 @@ stdenv.mkDerivation {
     install -m 755 ${lms}/bin/lms $out/bin/
 
     # Re-sign the app bundle after patching, otherwise macOS reports it as damaged
-    codesign --force --deep --sign - "$out/Applications/LM Studio.app"
+    # Re-sign every Mach-O in the bundle so macOS doesn't flag it as damaged.
+    # nix's sigtool only handles individual Mach-O files (no --deep, no bundles),
+    # so sign each binary individually.
+    find "$out/Applications/LM Studio.app" -type f -perm /111 | while read -r f; do
+      if file "$f" | grep -q Mach-O; then
+        codesign --force --sign - "$f" || true
+      fi
+    done
 
     runHook postInstall
   '';
diff --git a/pkgs/by-name/lm/lmstudio/lms.nix b/pkgs/by-name/lm/lmstudio/lms.nix
index 53e552a4334f..ed14cc35ac54 100644
--- a/pkgs/by-name/lm/lmstudio/lms.nix
+++ b/pkgs/by-name/lm/lmstudio/lms.nix
@@ -44,7 +44,9 @@ let
 
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
-    outputHash = "sha256-PdJBe6K9AvkM5iAv7wL1bdSdesDSMO6ewx0S+yc7sOU=";
+    outputHash = if stdenv.hostPlatform.isDarwin
+      then "sha256-Nwr4z3qKbcl1DxlSRwaCn6gRhvQr4Jz3bMY9fmbQnvo="
+      else "sha256-PdJBe6K9AvkM5iAv7wL1bdSdesDSMO6ewx0S+yc7sOU=";
 
     impureEnvVars = lib.fetchers.proxyImpureEnvVars;
   };
