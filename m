From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arpack-mpi: reduce thunks by self containing override attribute
Date: Sat, 02 Aug 2025 15:06:43 +0000
Message-ID: <430400.patch.166116506cba@nixpkgs.nixlore.dev>
In-Reply-To: <430400@nixpkgs.nixlore.dev>
References: <430400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430400/commits/166116506cba933c458bd8ba79dea0721bb7ce91
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arpack-mpi/package.nix | 7 +++++++
 pkgs/by-name/ar/arpack/package.nix     | 2 +-
 pkgs/top-level/all-packages.nix        | 2 --
 3 files changed, 8 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ar/arpack-mpi/package.nix

diff --git a/pkgs/by-name/ar/arpack-mpi/package.nix b/pkgs/by-name/ar/arpack-mpi/package.nix
new file mode 100644
index 000000000000..08cdb7f25ff9
--- /dev/null
+++ b/pkgs/by-name/ar/arpack-mpi/package.nix
@@ -0,0 +1,7 @@
+{
+  arpack,
+}:
+
+arpack.override {
+  useMpi = true;
+}
diff --git a/pkgs/by-name/ar/arpack/package.nix b/pkgs/by-name/ar/arpack/package.nix
index 494e0c0db673..115e754ad2f4 100644
--- a/pkgs/by-name/ar/arpack/package.nix
+++ b/pkgs/by-name/ar/arpack/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "opencollab";
     repo = "arpack-ng";
     tag = finalAttrs.version;
-    sha256 = "sha256-HCvapLba8oLqx9I5+KDAU0s/dTmdWOEilS75i4gyfC0=";
+    hash = "sha256-HCvapLba8oLqx9I5+KDAU0s/dTmdWOEilS75i4gyfC0=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30e09f146f38..77ec517a472b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1368,8 +1368,6 @@ with pkgs;
   arduino-core = callPackage ../development/embedded/arduino/arduino-core/chrootenv.nix { };
   arduino-core-unwrapped = callPackage ../development/embedded/arduino/arduino-core { };
 
-  arpack-mpi = arpack.override { useMpi = true; };
-
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
   autoflake = with python3.pkgs; toPythonApplication autoflake;
