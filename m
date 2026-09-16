From: "Paul Scarrone" <paul@scarrone.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] crystal_1_21: init at 1.21.0
Date: Wed, 16 Sep 2026 12:28:02 +0000
Message-ID: <563879.patch.dd950bb1ac52@nixpkgs.nixlore.dev>
In-Reply-To: <563879@nixpkgs.nixlore.dev>
References: <563879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563879/commits/dd950bb1ac5285600e345f5b8ea26559e28d75c0
X-GitHub-Login: ninjapanzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/crystal-lang/crystal/releases/tag/1.21.0

Bootstrapped from the 1.10.1 binary and built against LLVM 22, the
same shape as crystal_1_19. The default `crystal` attribute is left
at 1.19; flipping it is #512881's decision and carries the reverse
dependency rebuilds that PR already surveyed.

Since crystal-lang/crystal#16991 (in 1.21) `man/crystal.1` is no
longer committed: `make install` renders every page under doc/man/
from asciidoc with asciidoctor. The install phase now does the same
for 1.21 and later, and installs every rendered page rather than
crystal.1 alone, which matches upstream's `install_man`.

Assisted-by: Claude Code (claude-fable-5-1)
---
 .../development/compilers/crystal/default.nix | 21 +++++++++++++++++--
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 20 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 1a276a9eed70..7165aee268f9 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -25,6 +25,7 @@
   pcre2,
   pkg-config,
   installShellFiles,
+  asciidoctor,
   readline,
   tzdata,
   which,
@@ -181,7 +182,8 @@ let
         pkg-config
         llvmPackages.llvm
         installShellFiles
-      ];
+      ]
+      ++ lib.optionals (lib.versionAtLeast version "1.21") [ asciidoctor ];
       buildInputs = [
         boehmgc
         pcre2
@@ -238,7 +240,14 @@ let
 
         installShellCompletion --cmd ${finalAttrs.meta.mainProgram} etc/completion.*
 
-        installManPage man/crystal.1
+        ${lib.optionalString (lib.versionAtLeast version "1.21") ''
+          mkdir -p man
+          for adoc in doc/man/*.adoc; do
+            asciidoctor -a crystal_version=${version} -b manpage \
+              -o man/$(basename "$adoc" .adoc).1 "$adoc"
+          done
+        ''}
+        installManPage man/*.1
 
         install -Dm644 -t $out/share/licenses/crystal LICENSE README.md
 
@@ -341,5 +350,13 @@ rec {
     doCheck = false;
   };
 
+  crystal_1_21 = generic {
+    version = "1.21.0";
+    sha256 = "sha256-QnFj6JIWdfkTLKvqT3R9LwdImwunkLz+YTDVmPtKSzk=";
+    binary = binaryCrystal_1_10;
+    llvmPackages = llvmPackages_22;
+    doCheck = false;
+  };
+
   crystal = crystal_1_19;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2148a29c465c..ea668959ebfe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3170,6 +3170,7 @@ with pkgs;
     crystal_1_17
     crystal_1_18
     crystal_1_19
+    crystal_1_21
     crystal
     ;
 
