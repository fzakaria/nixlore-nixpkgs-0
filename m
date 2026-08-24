From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shortenPerlShebang: Drop
Date: Mon, 24 Aug 2026 15:02:26 +0000
Message-ID: <556103.patch.b10f45f5136d@nixpkgs.nixlore.dev>
In-Reply-To: <556103@nixpkgs.nixlore.dev>
References: <556103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556103/commits/b10f45f5136d05e66ce907fd05f2a3df0c0b1b49
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shortenPerlShebang/package.nix        | 11 -----------
 .../sh/shortenPerlShebang/shorten-perl-shebang.sh     |  4 ----
 pkgs/top-level/aliases.nix                            |  1 +
 3 files changed, 1 insertion(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shortenPerlShebang/package.nix
 delete mode 100644 pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh

diff --git a/pkgs/by-name/sh/shortenPerlShebang/package.nix b/pkgs/by-name/sh/shortenPerlShebang/package.nix
deleted file mode 100644
index 7b8037a44709..000000000000
--- a/pkgs/by-name/sh/shortenPerlShebang/package.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{
-  lib,
-  makeSetupHook,
-  dieHook,
-}:
-
-makeSetupHook {
-  name = "shorten-perl-shebang-hook";
-  propagatedBuildInputs = [ dieHook ];
-  meta.license = lib.licenses.mit;
-} ./shorten-perl-shebang.sh
diff --git a/pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh b/pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh
deleted file mode 100644
index e573ba0b13db..000000000000
--- a/pkgs/by-name/sh/shortenPerlShebang/shorten-perl-shebang.sh
+++ /dev/null
@@ -1,4 +0,0 @@
-# Deprecated. Invocation in derivations can be safely removed.
-shortenPerlShebang() {
-  :
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c727ff8c2d88..67347c9e2dd8 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2237,6 +2237,7 @@ mapAliases {
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
   shisho = throw "'shisho' has been removed, as it is archived upstream. Consider using 'semgrep', 'opengrep', or 'ast-grep' instead"; # Added 2026-04-28
+  shortenPerlShebang = throw "'shortenPerlShebang' was already no-op and can be removed"; # Added 2026-08-24
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
