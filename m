From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cel-go: 0.21.0 -> 0.27.0
Date: Sat, 14 Feb 2026 22:49:42 +0000
Message-ID: <490528.patch.b8c53d20c550@nixpkgs.nixlore.dev>
In-Reply-To: <490528@nixpkgs.nixlore.dev>
References: <490528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490528/commits/b8c53d20c550df022dbcd3d22951933326dcba76
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cel-go/package.nix | 42 +++++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ce/cel-go/package.nix b/pkgs/by-name/ce/cel-go/package.nix
index df3c11d397cf..242b261a581f 100644
--- a/pkgs/by-name/ce/cel-go/package.nix
+++ b/pkgs/by-name/ce/cel-go/package.nix
@@ -3,21 +3,41 @@
   buildGoModule,
   fetchFromGitHub,
 }:
+let
+  cel-spec = buildGoModule (finalAttrs: {
+    pname = "cel-spec";
+    version = "0.25.1";
 
+    src = fetchFromGitHub {
+      owner = "google";
+      repo = "cel-spec";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-D9NHnQerquU2nDhDIheHmzV2FUwKi+MfTO+sehMXudg=";
+    };
+
+    vendorHash = "sha256-7Ngemih4jRO6VHSH2QxU/p1Q/E/ukUZ5wuUbZzRj6kA=";
+
+    installPhase = ''
+      runHook preInstall
+      cp -r . $out
+      runHook postInstall
+    '';
+  });
+in
 buildGoModule (finalAttrs: {
   pname = "cel-go";
-  version = "0.21.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "cel-go";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-t451e3Pkkt4pmBvS0DBSHOVg7P8ipJd28XyiQ6P/QIQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gry3Kwx9SKFxLrUCVpg4hxv5J1R6HzHWW9W0OG7dpKA=";
   };
 
   modRoot = "repl";
 
-  vendorHash = "sha256-t/GEbpnqpLQ79ETqS9TAgy+2z9FoifAmkHbfKUxDBZA=";
+  vendorHash = "sha256-J0O3yGBYsX+9Eel0O5crUJxk0DNLxob/Tsue57O9Toc=";
 
   subPackages = [
     "main"
@@ -28,16 +48,26 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
+  postPatch = ''
+    substituteInPlace repl/go.mod \
+      --replace-fail "../../cel-spec" "./cel-spec"
+  '';
+
+  preBuild = ''
+    mkdir cel-spec
+    cp -r ${cel-spec}/* cel-spec
+  '';
+
   postInstall = ''
     mv $out/bin/{main,cel-go}
   '';
 
   meta = {
+    changelog = "https://github.com/google/cel-go/releases/tag/${finalAttrs.src.tag}";
     description = "Fast, portable, non-Turing complete expression evaluation with gradual typing";
-    mainProgram = "cel-go";
     homepage = "https://github.com/google/cel-go";
-    changelog = "https://github.com/google/cel-go/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.asl20;
+    mainProgram = "cel-go";
     maintainers = [ ];
   };
 })
