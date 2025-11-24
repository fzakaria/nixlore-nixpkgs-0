From: "WeetHet" <stas.ale66@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-run: init at 0.1.0.0-alpha.2
Date: Mon, 24 Nov 2025 19:02:55 +0000
Message-ID: <464655.patch.99c5f4493865@nixpkgs.nixlore.dev>
In-Reply-To: <464655@nixpkgs.nixlore.dev>
References: <464655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464655/commits/99c5f449386551ec84b4fb1758516f7d1e6d7136
X-GitHub-Login: WeetHet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-run/nix-run.nix | 40 +++++++++++++++++++++++++++++
 pkgs/by-name/ni/nix-run/package.nix |  7 +++++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-run/nix-run.nix
 create mode 100644 pkgs/by-name/ni/nix-run/package.nix

diff --git a/pkgs/by-name/ni/nix-run/nix-run.nix b/pkgs/by-name/ni/nix-run/nix-run.nix
new file mode 100644
index 000000000000..efd371ef09e2
--- /dev/null
+++ b/pkgs/by-name/ni/nix-run/nix-run.nix
@@ -0,0 +1,40 @@
+{
+  mkDerivation,
+  attoparsec,
+  base,
+  fetchgit,
+  filepath,
+  hercules-ci-optparse-applicative,
+  hpack,
+  lib,
+  nix-derivation,
+  process,
+  relude,
+  unix,
+}:
+mkDerivation rec {
+  pname = "nix-run";
+  version = "0.1.0.0-alpha.2";
+  src = fetchgit {
+    url = "https://tangled.org/weethet.bsky.social/nix-run";
+    tag = version;
+    hash = "sha256-vnYD3N32H6eEPLis8eNlglXVY+guP5DDKCf2z7CLzwA=";
+  };
+  isLibrary = false;
+  isExecutable = true;
+  libraryToolDepends = [ hpack ];
+  executableHaskellDepends = [
+    attoparsec
+    base
+    filepath
+    hercules-ci-optparse-applicative
+    nix-derivation
+    process
+    relude
+    unix
+  ];
+  prePatch = "hpack";
+  homepage = "https://tangled.org/@weethet.bsky.social/nix-run";
+  license = lib.licenses.bsd3;
+  mainProgram = "nix-run";
+}
diff --git a/pkgs/by-name/ni/nix-run/package.nix b/pkgs/by-name/ni/nix-run/package.nix
new file mode 100644
index 000000000000..eb3e2a26c35e
--- /dev/null
+++ b/pkgs/by-name/ni/nix-run/package.nix
@@ -0,0 +1,7 @@
+{ lib, haskellPackages }:
+(haskellPackages.callPackage ./nix-run.nix { }).overrideAttrs (old: {
+  meta = old.meta // {
+    description = "A non-experimental replacement for nix run";
+    maintainers = [ lib.maintainers.WeetHet ];
+  };
+})
