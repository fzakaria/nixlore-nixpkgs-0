From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] docbook2x: move env variable(s) into env for structuredAttrs
Date: Wed, 11 Feb 2026 10:06:56 +0000
Message-ID: <489376.patch.be10a1afbac4@nixpkgs.nixlore.dev>
In-Reply-To: <489376@nixpkgs.nixlore.dev>
References: <489376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489376/commits/be10a1afbac42fa156085c05663b1bfca00d3e89
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docbook2x/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/docbook2x/package.nix b/pkgs/by-name/do/docbook2x/package.nix
index fbbe6e3daeb2..3413918f9499 100644
--- a/pkgs/by-name/do/docbook2x/package.nix
+++ b/pkgs/by-name/do/docbook2x/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   # configure tries to find osx in PATH and hardcodes the resulting path
   # (if any) on the Perl code. this fails under strictDeps, so override
   # the autoconf test:
-  OSX = "${opensp}/bin/osx";
+  env.OSX = "${opensp}/bin/osx";
 
   postConfigure = ''
     # Broken substitution is used for `perl/config.pl', which leaves literal
