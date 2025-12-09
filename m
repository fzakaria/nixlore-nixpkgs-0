From: =?utf-8?q?Nikodem_Rabuli=C5=84ski?= <nikodem@rabulinski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo-runner: unbreak on darwin
Date: Tue, 09 Dec 2025 13:59:29 +0000
Message-ID: <469296.patch.39d4a80448b2@nixpkgs.nixlore.dev>
In-Reply-To: <469296@nixpkgs.nixlore.dev>
References: <469296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469296/commits/39d4a80448b2431659be8d6fdc043343268b8a82
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to disable a docker-specific test,
which should not be supported anyway.

(cherry picked from commit fec211858d4bfa846d67a02431c8fcfcd4edecf6)
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index 121c3ece070d..8cb94479a2d7 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -38,6 +38,10 @@ let
     # These tests rely on outbound IP address
     "TestHandler"
     "TestHandler_gcCache"
+  ]
+  ++ lib.optionals stdenv.isDarwin [
+    # Uses docker-specific options, unsupported on Darwin
+    "TestMergeJobOptions"
   ];
 in
 buildGoModule rec {
@@ -92,8 +96,6 @@ buildGoModule rec {
   };
 
   meta = with lib; {
-    # Cannot process container options: '--pid=host --device=/dev/sda': 'unknown server OS: darwin'
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Runner for Forgejo based on act";
     homepage = "https://code.forgejo.org/forgejo/runner";
     changelog = "https://code.forgejo.org/forgejo/runner/releases/tag/${src.rev}";
