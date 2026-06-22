From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] indilib: fix i686-linux build
Date: Mon, 22 Jun 2026 15:16:37 +0000
Message-ID: <534274.patch.44f819819599@nixpkgs.nixlore.dev>
In-Reply-To: <534274@nixpkgs.nixlore.dev>
References: <534274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534274/commits/44f819819599755fd35c08211051d47b5df1a03b
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the i686 build by preventing x87 extended precision for the
test-scopesim floating point checks.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .../libraries/science/astronomy/indilib/default.nix         | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/default.nix b/pkgs/development/libraries/science/astronomy/indilib/default.nix
index a4b8a21ca9dc..9306dcbe2b3c 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/default.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/default.nix
@@ -72,6 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
   # Socket address collisions between tests
   enableParallelChecking = false;
 
+  # Floating point behavior on i686 causes test-scopesim failures. Preventing
+  # extended precision fixes this problem.
+  env = lib.optionalAttrs stdenv.hostPlatform.isi686 {
+    NIX_CFLAGS_COMPILE = "-ffloat-store";
+  };
+
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     for f in $out/lib/udev/rules.d/*.rules
     do
