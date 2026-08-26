From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jet: fix native image with GraalVM 25.2.4
Date: Wed, 26 Aug 2026 06:13:23 +0000
Message-ID: <556631.patch.d5f4df73f723@nixpkgs.nixlore.dev>
In-Reply-To: <556631@nixpkgs.nixlore.dev>
References: <556631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556631/commits/d5f4df73f723dde032f4235dace38b0b96d369d8
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GraalVM 25.1 removed automatic feature discovery, so explicitly
register graal-build-time's InitAtBuildTimeFeature. Also set Jet's
native-image property so its native patches are applied.

Add an install check covering JSON-to-keywordized-EDN conversion.

Assisted-by: Pi coding agent (OpenAI Codex GPT-5.6-sol)
---
 pkgs/by-name/je/jet/package.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/by-name/je/jet/package.nix b/pkgs/by-name/je/jet/package.nix
index 05acfa309648..e0d5ddcc2db6 100644
--- a/pkgs/by-name/je/jet/package.nix
+++ b/pkgs/by-name/je/jet/package.nix
@@ -19,8 +19,24 @@ buildGraalvmNativeImage (finalAttrs: {
     "-H:Log=registerResource:"
     "--no-fallback"
     "--no-server"
+    "-J-Djet.native=true"
+    # GraalVM >= 25.1 no longer discovers @AutomaticFeature annotations.
+    "--features=InitAtBuildTimeFeature"
   ];
 
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    output="$(
+      printf '%s\n' '{"value":1}' \
+        | $out/bin/jet --from json --to edn --keywordize
+    )"
+    test "$output" = '{:value 1}'
+
+    runHook postInstallCheck
+  '';
+
   passthru.tests.version = testers.testVersion {
     inherit (finalAttrs) version;
     package = finalAttrs.finalPackage;
