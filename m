From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyscraper: fix build with enableXdg = true
Date: Sun, 23 Aug 2026 19:23:37 +0000
Message-ID: <555827.patch.a4db4e8b6b0c@nixpkgs.nixlore.dev>
In-Reply-To: <555827@nixpkgs.nixlore.dev>
References: <555827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555827/commits/a4db4e8b6b0c73e56248946f9801907174a465c0
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The XDG define is a commented-out line in skyscraper.pro, and the package
uncommented it with an exact --replace-fail on "#DEFINES+=XDG". Upstream
respaced that comment to "#DEFINES += XDG" in 3.20.3, so since then every
enableXdg build has failed in patchPhase:

  substituteStream() in derivation skyscraper-3.20.4:
  ERROR: pattern \#DEFINES+=XDG doesn't match anything in file 'skyscraper.pro'

enableXdg defaults to false, so no CI job builds that path and the breakage
went unnoticed through two releases.

Set the define on the qmake command line instead of editing the comment, so
the package no longer depends on how upstream formats it.

Verified both ways: with enableXdg = true the banner from `Skyscraper
--version` now shows the "(XDG)" marker that src/strtools.cpp emits under
`#ifdef XDG`, and the default build still shows no marker.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sk/skyscraper/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skyscraper/package.nix b/pkgs/by-name/sk/skyscraper/package.nix
index 55e97f446919..43a991842023 100644
--- a/pkgs/by-name/sk/skyscraper/package.nix
+++ b/pkgs/by-name/sk/skyscraper/package.nix
@@ -40,9 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  postPatch = lib.optionalString enableXdg ''
-    substituteInPlace skyscraper.pro --replace-fail "#DEFINES+=XDG" "DEFINES+=XDG"
-  '';
+  # skyscraper.pro carries the define as a commented-out line, so it is set on
+  # the qmake command line rather than by uncommenting: upstream respaced that
+  # comment in 3.20.3, which silently broke the substitution this used to do.
+  qmakeFlags = lib.optional enableXdg "DEFINES+=XDG";
 
   postInstall = ''
     installShellCompletion --cmd Skyscraper \
