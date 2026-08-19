From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _4ti2: fix cross-compilation
Date: Wed, 19 Aug 2026 17:31:13 +0000
Message-ID: <554385.patch.e7207d878e12@nixpkgs.nixlore.dev>
In-Reply-To: <554385@nixpkgs.nixlore.dev>
References: <554385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554385/commits/e7207d878e129035de1acb86095e2bf3864d960e
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_4/_4ti2/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
index b122337eea46..98391252bd18 100644
--- a/pkgs/by-name/_4/_4ti2/package.nix
+++ b/pkgs/by-name/_4/_4ti2/package.nix
@@ -26,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/{groebner/script.template.in,zsolve/{graver,hilbert}.template} \
       --replace-fail 'SCRIPT=$(realpath $(which "$0"))' \
                      'SCRIPT=$(realpath $(${lib.getExe which} "$0"))'
+  ''
+  + lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    # configure.ac tries to compile and execute a specific test file here
+    substituteInPlace configure.ac \
+      --replace-fail "CHECK_TRAPV" ""
   '';
 
   nativeBuildInputs = [
