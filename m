From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] installFonts: provide a default installPhase
Date: Sun, 31 May 2026 21:35:13 +0000
Message-ID: <526518.patch.f8689904635a@nixpkgs.nixlore.dev>
In-Reply-To: <526518@nixpkgs.nixlore.dev>
References: <526518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526518/commits/f8689904635abc8a21a1a31f834c5b6504c5810b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Font sources frequently ship a Makefile with no `install` target, so the
stdenv default installPhase (`make install`) fails. Every such package had
to hand-write an empty installPhase doing nothing but `runHook preInstall`/
`runHook postInstall` to suppress it.

Provide that as the default in the hook instead. It is set as the
installPhase *variable* rather than a function because stdenv defines the
installPhase() function after setup hooks are sourced; the `-z` guard keeps
a package's own installPhase attribute taking precedence.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/build-support/setup-hooks/install-fonts.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/install-fonts.sh b/pkgs/build-support/setup-hooks/install-fonts.sh
index 2e63cd75f0a5..4f2bfffcfa3f 100644
--- a/pkgs/build-support/setup-hooks/install-fonts.sh
+++ b/pkgs/build-support/setup-hooks/install-fonts.sh
@@ -22,6 +22,14 @@
 #
 preInstallHooks+=(installFonts)
 
+# Default installPhase so font packages needn't hand-write one just to skip
+# stdenv's `make install` (font sources often ship a Makefile with no install
+# target). Must be a variable, not a function: stdenv defines installPhase()
+# after setup hooks load. The -z guard lets a package's own installPhase win.
+if [ -z "${installPhase:-}" ]; then
+  installPhase=$'runHook preInstall\nrunHook postInstall'
+fi
+
 installFont() {
   if (($# != 2)); then
     nixErrorLog "expected 2 arguments!"
