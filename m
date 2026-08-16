From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] writeTextFile: enable strictDeps, enable structuredAttrs
Date: Sun, 16 Aug 2026 16:43:39 +0000
Message-ID: <553372.patch.54ad89932163@nixpkgs.nixlore.dev>
In-Reply-To: <553372@nixpkgs.nixlore.dev>
References: <553372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553372/commits/54ad89932163790a031ef8c660008eff866ca48b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md            | 2 ++
 pkgs/build-support/trivial-builders/default.nix | 6 +++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index e54ceb5c9345..49d268235f09 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -80,6 +80,8 @@
 
 - `tengine` has been removed as it has seen seriously delayed responses to security vulnerabilities.
 
+- `writeTextFile` now uses structured attributes and `passAsFile` is no longer used or supported.
+
 - `nix-serve-ng` (and `haskellPackages.nix-serve-ng`) is now built against Lix instead of CppNix, following upstream which has switched to Lix as its supported Nix implementation.
 
 - Linux kernel configuration has been moved out of the `linux-kernel` field of the platform structure into the kernel builders:
diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
index 4f4b6a9e5911..9a971b1b340b 100644
--- a/pkgs/build-support/trivial-builders/default.nix
+++ b/pkgs/build-support/trivial-builders/default.nix
@@ -108,9 +108,7 @@ rec {
 
     extendDrvArgs =
       let
-        defaultPassAsFile = [ "text" ];
         removedDerivationNames = [
-          "passAsFile"
           "meta"
           "passthru"
         ];
@@ -149,7 +147,9 @@ rec {
               Ensure that the path starts with a / and specifies at least the filename.
             '';
           destination;
-        passAsFile = defaultPassAsFile ++ derivationArgs.passAsFile or [ ];
+
+        __structuredAttrs = true;
+        strictDeps = true;
 
         buildCommand = ''
           target=$out$destination
