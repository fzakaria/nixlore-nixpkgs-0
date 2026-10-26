From: "Ross Carter" <rosscarter0423@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perlPackages.TextCSV: fix cross-compilation
Date: Mon, 26 Oct 2026 17:13:36 +0000
Message-ID: <579303.patch.8dd1cd75c7d9@nixpkgs.nixlore.dev>
In-Reply-To: <579303@nixpkgs.nixlore.dev>
References: <579303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579303/commits/8dd1cd75c7d94031f6eda664713a77e3456a64b0
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makefile.PL requires Text::CSV to read its version, which loads
Text::CSV_PP and through it Scalar::Util or B. Cross builds run
Makefile.PL with miniperl, which cannot load XS modules, so
Makefile.PL bails out without writing a Makefile and the build
produces an empty output.

Preset $Text::CSV::Worker under cross so Text::CSV skips loading a
backend during configure.

Assisted-by: Claude Code (Claude Opus 4.7)
---
 pkgs/top-level/perl-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 79f41ebdded9..14eec815a2d7 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -36221,6 +36221,10 @@ with self;
       url = "mirror://cpan/authors/id/I/IS/ISHIGAKI/Text-CSV-2.03.tar.gz";
       hash = "sha256-SLvOnyNJNaiFlWGOBN0UFigkbWUPKnJgJN8cE34LZfs=";
     };
+    preConfigure = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      substituteInPlace Makefile.PL \
+        --replace-fail "eval q| require Text::CSV |;" "\$Text::CSV::Worker = 'Text::CSV_PP'; eval q| require Text::CSV |;"
+    '';
     meta = {
       description = "Comma-separated values manipulator (using XS or PurePerl)";
       license = with lib.licenses; [
