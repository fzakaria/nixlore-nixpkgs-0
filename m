From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-info: use runCommandLocal for diagnostic builds
Date: Mon, 28 Sep 2026 09:37:18 +0000
Message-ID: <567809.patch.87284105795f@nixpkgs.nixlore.dev>
In-Reply-To: <567809@nixpkgs.nixlore.dev>
References: <567809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567809/commits/87284105795fe0aa9935ed8356e13d1ba48fdd1d
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/info/multiuser.nix      | 2 +-
 pkgs/tools/nix/info/relaxedsandbox.nix | 2 +-
 pkgs/tools/nix/info/sandbox.nix        | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/nix/info/multiuser.nix b/pkgs/tools/nix/info/multiuser.nix
index bfb110c67557..ee9958081977 100644
--- a/pkgs/tools/nix/info/multiuser.nix
+++ b/pkgs/tools/nix/info/multiuser.nix
@@ -1,7 +1,7 @@
 let
   pkgs = import <nixpkgs> { };
 in
-pkgs.runCommand "diagnostics-multiuser" { } ''
+pkgs.runCommandLocal "diagnostics-multiuser" { } ''
   set -x
   # no cache: ${toString builtins.currentTime}
   # For reproducibility, nix always uses nixbld group:
diff --git a/pkgs/tools/nix/info/relaxedsandbox.nix b/pkgs/tools/nix/info/relaxedsandbox.nix
index 9d5d1ce7d0fa..7b95f7ae2474 100644
--- a/pkgs/tools/nix/info/relaxedsandbox.nix
+++ b/pkgs/tools/nix/info/relaxedsandbox.nix
@@ -1,7 +1,7 @@
 let
   pkgs = import <nixpkgs> { };
 in
-pkgs.runCommand "diagnostics-sandbox"
+pkgs.runCommandLocal "diagnostics-sandbox"
   {
     __noChroot = true;
   }
diff --git a/pkgs/tools/nix/info/sandbox.nix b/pkgs/tools/nix/info/sandbox.nix
index f7237f5ecc8f..73f1d8af61de 100644
--- a/pkgs/tools/nix/info/sandbox.nix
+++ b/pkgs/tools/nix/info/sandbox.nix
@@ -1,7 +1,7 @@
 let
   pkgs = import <nixpkgs> { };
 in
-pkgs.runCommand "diagnostics-sandbox" { } ''
+pkgs.runCommandLocal "diagnostics-sandbox" { } ''
   set -x
   # no cache: ${toString builtins.currentTime}
   test -d "$(dirname "$out")/../var/nix"
