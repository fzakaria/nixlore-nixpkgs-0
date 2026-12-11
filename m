From: "cktiel" <tiel@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bms-to-osu: use dotnet 10
Date: Fri, 11 Dec 2026 05:36:05 +0000
Message-ID: <600635.patch.422f03984db9@nixpkgs.nixlore.dev>
In-Reply-To: <600635@nixpkgs.nixlore.dev>
References: <600635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600635/commits/422f03984db92fff84c7f07378188d18d3e21823
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 16fcd4dab1ca7ad46767b0440770e5d43532a0bd)
---
 pkgs/by-name/bm/bms-to-osu/deps.json   | 15 ---------------
 pkgs/by-name/bm/bms-to-osu/package.nix | 13 +++++++++++++
 2 files changed, 13 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/bm/bms-to-osu/deps.json b/pkgs/by-name/bm/bms-to-osu/deps.json
index 567b37a938f6..42879dfaf8f5 100644
--- a/pkgs/by-name/bm/bms-to-osu/deps.json
+++ b/pkgs/by-name/bm/bms-to-osu/deps.json
@@ -54,26 +54,11 @@
     "version": "0.17.1",
     "hash": "sha256-sVuArQwL2dzytCei2fhCNg1Bcm4vntPb+PpXStk3rqM="
   },
-  {
-    "pname": "System.Diagnostics.DiagnosticSource",
-    "version": "6.0.0",
-    "hash": "sha256-RY9uWSPdK2fgSwlj1OHBGBVo3ZvGQgBJNzAsS5OGMWc="
-  },
-  {
-    "pname": "System.Runtime.CompilerServices.Unsafe",
-    "version": "6.0.0",
-    "hash": "sha256-bEG1PnDp7uKYz/OgLOWs3RWwQSVYm+AnPwVmAmcgp2I="
-  },
   {
     "pname": "System.Text.Encoding.CodePages",
     "version": "6.0.0",
     "hash": "sha256-nGc2A6XYnwqGcq8rfgTRjGr+voISxNe/76k2K36coj4="
   },
-  {
-    "pname": "System.ValueTuple",
-    "version": "4.5.0",
-    "hash": "sha256-niH6l2fU52vAzuBlwdQMw0OEoRS/7E1w5smBFoqSaAI="
-  },
   {
     "pname": "Terminal.Gui",
     "version": "1.7.2",
diff --git a/pkgs/by-name/bm/bms-to-osu/package.nix b/pkgs/by-name/bm/bms-to-osu/package.nix
index 457eaa17e51d..d52e6ebb1097 100644
--- a/pkgs/by-name/bm/bms-to-osu/package.nix
+++ b/pkgs/by-name/bm/bms-to-osu/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildDotnetModule,
+  dotnetCorePackages,
   ncurses,
   ffmpeg,
 }:
@@ -17,6 +18,18 @@ buildDotnetModule {
     hash = "sha256-JaehaKjV2fGyH6hAKwoo0t2B+hRWOjpQoIJpZq8J8C8=";
   };
 
+  dotnet-sdk = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.runtime_10_0;
+
+  patchPhase = ''
+    substituteInPlace BmsToOsu/BmsToOsu.csproj \
+      --replace-fail net8.0 net10
+  '';
+
+  dotnetFlags = [
+    "-p:TargetFramework=net10.0"
+  ];
+
   makeWrapperArgs = [
     "--suffix"
     "PATH"
