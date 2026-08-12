From: "Andreas Wendleder" <andreas.wendleder@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yosys: address review from GaetanLepage
Date: Wed, 12 Aug 2026 10:38:09 +0000
Message-ID: <551816.patch.a9d8fec5e868@nixpkgs.nixlore.dev>
In-Reply-To: <551816@nixpkgs.nixlore.dev>
References: <551816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551816/commits/a9d8fec5e868a57d24a8bc3a6f132fd46268496c
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add __structuredAttrs = true and strictDeps = true.
- Reorder fetchSubmodules before hash.
- Split postPatch into two concatenated '' strings, one per distinct
  patch operation, keeping the "skip plugin tests" comment out of the
  embedded shell script text.

Assisted-by: Claude Code (Claude Sonnet 5)
---
 pkgs/by-name/yo/yosys/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/yo/yosys/package.nix b/pkgs/by-name/yo/yosys/package.nix
index 83db7e6a6c88..13da8c1ffdbf 100644
--- a/pkgs/by-name/yo/yosys/package.nix
+++ b/pkgs/by-name/yo/yosys/package.nix
@@ -81,19 +81,24 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "yosys";
   version = "0.68";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "YosysHQ";
     repo = "yosys";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cf3L3Il717ReAcPTPNHZLwldDeCwuPqHYoxeQusBOOg=";
     fetchSubmodules = true;
+    hash = "sha256-cf3L3Il717ReAcPTPNHZLwldDeCwuPqHYoxeQusBOOg=";
   };
 
   postPatch = ''
     patchShebangs tests
     substituteInPlace tests/aiger/generate_mk.py \
       --replace-fail 'SHELL := /usr/bin/env bash' 'SHELL := ${stdenv.shell}'
-    # these plugin tests only work against the installed output, so skip them.
+  ''
+  # these plugin tests only work against the installed output, so skip them.
+  + ''
     rm tests/various/plugin.sh tests/various/ezcmdline_plugin.sh
   '';
 
