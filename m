From: "alper-han" <89567766+alper-han@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crossmacro-daemon: 1.2.1 -> 1.3.1
Date: Tue, 07 Jul 2026 22:53:57 +0000
Message-ID: <539403.patch.6f9dfd69ed55@nixpkgs.nixlore.dev>
In-Reply-To: <539403@nixpkgs.nixlore.dev>
References: <539403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539403/commits/6f9dfd69ed5533ae177c8ddedc2c8e2cc1c962fb
X-GitHub-Login: alper-han
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Apply missing Native AOT optimization flags (PublishAot, StripSymbols, etc.).
- Move zlib to buildInputs to resolve cross-compilation target library linkage.
---
 pkgs/by-name/cr/crossmacro-daemon/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crossmacro-daemon/package.nix b/pkgs/by-name/cr/crossmacro-daemon/package.nix
index c19cf34e5b24..b4e69eeef038 100644
--- a/pkgs/by-name/cr/crossmacro-daemon/package.nix
+++ b/pkgs/by-name/cr/crossmacro-daemon/package.nix
@@ -14,13 +14,13 @@
 
 buildDotnetModule rec {
   pname = "crossmacro-daemon";
-  version = "1.2.1";
+  version = "1.3.1";
 
   src = fetchFromGitHub {
     owner = "alper-han";
     repo = "CrossMacro";
     tag = "v${version}";
-    hash = "sha256-lMXp7ItwpZ14ATRKuR7Q8/FhfMNQ+YCgHL13oj6iBNs=";
+    hash = "sha256-2L25A2OO2Ju6n1QlblNBtKva1PfbidFz/QESjLBVuSU=";
   };
 
   projectFile = "src/CrossMacro.Daemon/CrossMacro.Daemon.csproj";
@@ -44,7 +44,16 @@ buildDotnetModule rec {
     zlib
   ];
 
-  dotnetFlags = [ "-p:Version=${version}" ];
+  dotnetFlags = [
+    "-p:PublishAot=true"
+    "-p:PublishReadyToRun=false"
+    "-p:OptimizationPreference=Speed"
+    "-p:StripSymbols=true"
+    "-p:IlcTrimMetadata=true"
+    "-p:DebugType=None"
+    "-p:DebugSymbols=false"
+    "-p:Version=${version}"
+  ];
 
   postInstall = ''
     install -Dm644 scripts/assets/io.github.alper_han.crossmacro.policy \
