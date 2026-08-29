From: "hnk" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] mojo: satisfy nixfmt, nixpkgs-vet, and maintainer checks
Date: Sat, 29 Aug 2026 04:09:48 +0000
Message-ID: <557600.patch.4944f35d03be@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600/commits/4944f35d03be7bfd3d4125ae4dc1bc837c30363a
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Grok 4.6
---
 maintainers/maintainer-list.nix       |  1 -
 pkgs/by-name/mo/mojo/llvm-ifs-nix.nix | 19 ++++++++++++-------
 pkgs/by-name/mo/mojo/package.nix      |  2 ++
 3 files changed, 14 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 2682dd8eec20..79c151280bd7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -11469,7 +11469,6 @@
     keys = [ { fingerprint = "F1C5 760E 45B9 9A44 72E9  6BFB D65C 9AFB 4C22 4DA3"; } ];
   };
   hnknkm = {
-    email = "hnkNkm@users.noreply.github.com";
     github = "hnkNkm";
     githubId = 109411672;
     name = "hnk";
diff --git a/pkgs/by-name/mo/mojo/llvm-ifs-nix.nix b/pkgs/by-name/mo/mojo/llvm-ifs-nix.nix
index 1bf18e88d949..7940654acb8a 100644
--- a/pkgs/by-name/mo/mojo/llvm-ifs-nix.nix
+++ b/pkgs/by-name/mo/mojo/llvm-ifs-nix.nix
@@ -16,6 +16,17 @@ stdenv.mkDerivation {
   dontBuild = true;
   dontFixup = true;
 
+  passAsFile = [ "bazelBuild" ];
+
+  # Keep this out of a bash heredoc so nixfmt can format the file.
+  bazelBuild = ''
+    filegroup(
+        name = "llvm-ifs",
+        srcs = glob(["**"]),
+        visibility = ["//visibility:public"],
+    )
+  '';
+
   installPhase = ''
     runHook preInstall
 
@@ -25,13 +36,7 @@ stdenv.mkDerivation {
       ln -s "${clangLinux}/bin/llvm-readtapi" "$out/tools/$plat/llvm-readtapi.stripped"
     done
 
-    cat >"$out/BUILD.bazel" <<'EOF'
-filegroup(
-    name = "llvm-ifs",
-    srcs = glob(["**"]),
-    visibility = ["//visibility:public"],
-)
-EOF
+    cp "$bazelBuildPath" "$out/BUILD.bazel"
     : >"$out/REPO.bazel"
 
     runHook postInstall
diff --git a/pkgs/by-name/mo/mojo/package.nix b/pkgs/by-name/mo/mojo/package.nix
index c16e7514b62e..6ad0f80a488a 100644
--- a/pkgs/by-name/mo/mojo/package.nix
+++ b/pkgs/by-name/mo/mojo/package.nix
@@ -720,6 +720,8 @@ let
         dontBuild = true;
         dontPatchELF = true;
         dontStrip = true;
+        strictDeps = true;
+        __structuredAttrs = true;
 
         nativeBuildInputs = [ makeWrapper ];
 
