From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsonpath: 0.9.1-unstable-2024-11-15 -> 0.10.0
Date: Mon, 27 Apr 2026 11:07:42 +0000
Message-ID: <513979.patch.106e92d0ff13@nixpkgs.nixlore.dev>
In-Reply-To: <513979@nixpkgs.nixlore.dev>
References: <513979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513979/commits/106e92d0ff13f7b36adc8045083a1b346eef59cb
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsonpath/package.nix | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/rs/rsonpath/package.nix b/pkgs/by-name/rs/rsonpath/package.nix
index cdcf2f612a33..ba8ec459c122 100644
--- a/pkgs/by-name/rs/rsonpath/package.nix
+++ b/pkgs/by-name/rs/rsonpath/package.nix
@@ -2,25 +2,20 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  unstableGitUpdater,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rsonpath";
-  version = "0.9.1-unstable-2024-11-15";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "rsonquery";
     repo = "rsonpath";
-    rev = "979e6374a68747dfba7b87b61bbe77951f749659";
-    hash = "sha256-YQCbkdv7PRf5hVXAGUg6DrtaCLIyS9nUGXsl8XHpKZU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lh58U5A4EeD+tQ3CZNE7YabwGIJ14Cv5dqbJ64JYNDk=";
   };
 
-  passthru.updateScript = unstableGitUpdater {
-    tagPrefix = "v";
-  };
-
-  cargoHash = "sha256-9pSn0f0VWsBg1z1UYGRtMb1z23htRm7qLmO80zvSjN8=";
+  cargoHash = "sha256-w1AODL95+O0jhzXvNrL9I+i2+jcZX3SvJDKrLWkI7c8=";
 
   cargoBuildFlags = [ "-p=rsonpath" ];
   cargoTestFlags = finalAttrs.cargoBuildFlags;
@@ -28,9 +23,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Experimental JSONPath engine for querying massive streamed datasets";
     homepage = "https://github.com/v0ldek/rsonpath";
-    changelog = "https://github.com/v0ldek/rsonpath/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/v0ldek/rsonpath/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ tbutter ];
     mainProgram = "rq";
   };
 })
