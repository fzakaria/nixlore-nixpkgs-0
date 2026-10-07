From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] linux: move `DTC_FLAGS` to `makeFlags`
Date: Wed, 07 Oct 2026 01:38:30 +0000
Message-ID: <571141.patch.01351c4fc6f2@nixpkgs.nixlore.dev>
In-Reply-To: <571141@nixpkgs.nixlore.dev>
References: <571141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571141/commits/01351c4fc6f27552c4d2fc9358816ceb62e7c03d
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reason for this to be inconsistent between invocations, and it
keeps flags out of our build targets variable.
---
 pkgs/os-specific/linux/kernel/build.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index 234d78931581..984000cefb40 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -225,7 +225,6 @@ lib.makeOverridable (
     ++ optional isModular "modules"
     ++ optionals buildDTBs [
       "dtbs"
-      "DTC_FLAGS=-@"
     ];
 
     installFlags = [
@@ -326,6 +325,8 @@ lib.makeOverridable (
     makeFlags = [
       "O=$(buildRoot)"
 
+      "DTC_FLAGS=-@"
+
       # We have a `modules` variable in the environment for our
       # split output, but the kernel Makefiles also define their
       # own `modules` variable. Their definition wins, but Make
