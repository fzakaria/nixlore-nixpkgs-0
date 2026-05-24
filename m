From: "ArikRahman" <arik@tamu.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Add jank
Date: Sun, 24 May 2026 04:19:35 +0000
Message-ID: <523533.patch.be7b5784af2a@nixpkgs.nixlore.dev>
In-Reply-To: <523533@nixpkgs.nixlore.dev>
References: <523533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523533/commits/be7b5784af2af017d950f540c5e9256eb59ab5d3
X-GitHub-Login: ArikRahman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/jank/default.nix | 27 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/development/compilers/jank/default.nix

diff --git a/pkgs/development/compilers/jank/default.nix b/pkgs/development/compilers/jank/default.nix
new file mode 100644
index 000000000000..76c20e1ff4f4
--- /dev/null
+++ b/pkgs/development/compilers/jank/default.nix
@@ -0,0 +1,27 @@
+# pkgs/development/compilers/jank/default.nix
+{ lib, stdenv, fetchFromGitHub, llvmPackages, ... }:
+
+stdenv.mkDerivation rec {
+  pname = "jank";
+  # Replace with the latest target version
+  version = "0.0.0";
+
+  src = fetchFromGitHub {
+    owner = "jank-lang";
+    repo = "jank";
+    rev = "v${version}";
+    # Temporarily use fakeHash to force Nix to output the correct hash during the first build
+    hash = lib.fakeHash;
+  };
+
+  # jank requires LLVM and C++ build inputs
+  buildInputs = [ llvmPackages.llvm ];
+
+  meta = with lib; {
+    description = "The native Clojure dialect hosted on LLVM";
+    homepage = "https://jank-lang.org";
+    license = licenses.mpl20;
+    # Add yourself as the maintainer
+    maintainers = [ maintainers.arik ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 412eb9b256dd..ed10d2f3b807 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4140,6 +4140,8 @@ with pkgs;
     inherit (emacs.pkgs.melpaStablePackages) irony;
   };
 
+  jank = callPackage ../development/compilers/jank { };
+
   openjfx17 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "17"; };
   openjfx21 = openjfx;
   openjfx25 = callPackage ../by-name/op/openjfx/package.nix { featureVersion = "25"; };
