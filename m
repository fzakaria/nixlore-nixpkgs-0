From: "seeker" <gmx472@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskwarrior3: fix build with system SQLite
Date: Mon, 09 Nov 2026 07:32:33 +0000
Message-ID: <585295.patch.5884fa73e311@nixpkgs.nixlore.dev>
In-Reply-To: <585295@nixpkgs.nixlore.dev>
References: <585295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585295/commits/5884fa73e3117812a8cddb992f17bf7cb54466b7
X-GitHub-Login: Seeker0472
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Provide SQLite and pkg-config for libsqlite3-sys when the Cargo setup
hook requests system libraries.

Apply the merged upstream fix to propagate SQLite through Corrosion's
static crate target to its C++ consumers.

https://github.com/GothenburgBitFactory/taskwarrior/pull/4223
Related to https://github.com/NixOS/nixpkgs/issues/570940

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ta/taskwarrior3/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ta/taskwarrior3/package.nix b/pkgs/by-name/ta/taskwarrior3/package.nix
index 1349172cdbbd..b3636472e240 100644
--- a/pkgs/by-name/ta/taskwarrior3/package.nix
+++ b/pkgs/by-name/ta/taskwarrior3/package.nix
@@ -10,10 +10,12 @@
   rustc,
   cargo,
   installShellFiles,
+  pkg-config,
 
   # buildInputs
   corrosion,
   libuuid,
+  sqlite,
 
   # passthru.tests
   nixosTests,
@@ -39,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-vNi/gVzIzTXuuPkWNimDwPJG7COWJATzGaT6J4UrrTk=";
   };
   patches = [
+    # Propagate system SQLite through the CMake/Rust bridge.
+    # https://github.com/GothenburgBitFactory/taskwarrior/pull/4223
+    (fetchpatch {
+      url = "https://github.com/GothenburgBitFactory/taskwarrior/commit/bd86de7a6e99b1bc8d1a8f5704a08571afd2cdef.patch";
+      hash = "sha256-6IAQlY5bExL9oCswIfs9D3MrcZKtQcSoNrEnAL46VXA=";
+    })
+
     # Installs properly Bash scripts, just like fish. See:
     # https://github.com/GothenburgBitFactory/taskwarrior/pull/4173
     (fetchpatch {
@@ -83,11 +92,13 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
     cargo
     installShellFiles
+    pkg-config
   ];
 
   buildInputs = [
     corrosion
     libuuid
+    sqlite
   ];
 
   # The test suite is run as an installCheck instead of a check: since
