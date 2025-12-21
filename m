From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qes: drop
Date: Sun, 21 Dec 2025 23:03:38 +0000
Message-ID: <473109.patch.ff93ab8b1520@nixpkgs.nixlore.dev>
In-Reply-To: <473109@nixpkgs.nixlore.dev>
References: <473109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473109/commits/ff93ab8b15203f20fa28b468bed2ba7d3f3682e2
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qe/qes/package.nix | 27 ---------------------------
 pkgs/top-level/aliases.nix      |  1 +
 2 files changed, 1 insertion(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/qe/qes/package.nix

diff --git a/pkgs/by-name/qe/qes/package.nix b/pkgs/by-name/qe/qes/package.nix
deleted file mode 100644
index c5449b06a1aa..000000000000
--- a/pkgs/by-name/qe/qes/package.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "qes";
-  version = "0.0.2";
-
-  src = fetchFromGitHub {
-    owner = "koekeishiya";
-    repo = "qes";
-    rev = "ddedf008f0c38b134501ad9f328447b671423d34"; # no tag
-    sha256 = "1w9ppid7jg6f4q7pq40lhm0whg7xmnxcmf3pb9xqfkq2zj2f7dxv";
-  };
-
-  makeFlags = [ "BUILD_PATH=$(out)/bin" ];
-
-  meta = {
-    description = "Quartz Event Synthesizer";
-    homepage = "https://github.com/koekeishiya/qes";
-    platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ lnl7 ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 50ebf60ae40f..776620b7bb91 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1376,6 +1376,7 @@ mapAliases {
   pythonFull = throw "'pythonFull' previously pointed to Python 2; use `python3` or `python2Full` if necessary"; # Converted to throw 2025-10-27
   pythonPackages = throw "`pythonPackages` previously pointed to Python 2; use `python3Packages` or `python2.pkgs` if necessary"; # Converted to throw 2025-10-27
   qcachegrind = throw "'qcachegrind' has been removed, as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
+  qes = throw "'qes' has been removed, as it has been merged into shkd"; # Added 2025-12-21
   qflipper = throw "'qflipper' has been renamed to/replaced by 'qFlipper'"; # Converted to throw 2025-10-27
   qnial = throw "'qnial' has been removed due to failing to build and being unmaintained"; # Added 2025-06-26
   qrscan = throw "qrscan has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-19
