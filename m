From: "Coca" <me@coca.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ss14-launcher: fix `__structuredAttrs` typo & `makeWrapperArgs`
Date: Wed, 21 Oct 2026 01:08:21 +0000
Message-ID: <576621.patch.fed8dbe8cb97@nixpkgs.nixlore.dev>
In-Reply-To: <576621@nixpkgs.nixlore.dev>
References: <576621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576621/commits/fed8dbe8cb97093be302960d337d5699a06b7623
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So turns out the package was never actually using structured attributes, lmao.

For some reason `makeWrapperArgs` started failing from this so it was fixed to be a proper nix list of args instead of a single string.
---
 pkgs/by-name/ss/ss14-launcher/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ss/ss14-launcher/package.nix b/pkgs/by-name/ss/ss14-launcher/package.nix
index 4ad7022b74f0..b7cc17b37c04 100644
--- a/pkgs/by-name/ss/ss14-launcher/package.nix
+++ b/pkgs/by-name/ss/ss14-launcher/package.nix
@@ -53,7 +53,7 @@ buildDotnetModule {
     fetchSubmodules = true;
   };
 
-  _structuredAttrs = true;
+  __structuredAttrs = true;
   strictDeps = true;
 
   nugetDeps = ./deps.json;
@@ -106,10 +106,11 @@ buildDotnetModule {
   ++ lib.optional pipewireSupport pipewire
   ++ lib.optional pulseaudioSupport libpulseaudio;
 
-  # ${soundfont-path} is escaped here:
-  # https://github.com/NixOS/nixpkgs/blob/d29975d32b1dc7fe91d5cb275d20f8f8aba399ad/pkgs/build-support/setup-hooks/make-wrapper.sh#L126C35-L126C45
-  # via https://www.gnu.org/software/bash/manual/html_node/Shell-Parameter-Expansion.html under ${parameter@operator}
-  makeWrapperArgs = [ "--set ROBUST_SOUNDFONT_OVERRIDE ${soundfont-path}" ];
+  makeWrapperArgs = [
+    "--set"
+    "ROBUST_SOUNDFONT_OVERRIDE"
+    soundfont-path
+  ];
 
   nativeBuildInputs = [
     iconConvTools
