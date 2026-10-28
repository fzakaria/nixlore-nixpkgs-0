From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcpkali: drop
Date: Wed, 28 Oct 2026 18:32:04 +0000
Message-ID: <580180.patch.541de093d674@nixpkgs.nixlore.dev>
In-Reply-To: <580180@nixpkgs.nixlore.dev>
References: <580180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580180/commits/541de093d6741747288cb685aa935a7b2b5b43f7
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source code repository is gone.
---
 pkgs/by-name/tc/tcpkali/package.nix | 35 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/tc/tcpkali/package.nix

diff --git a/pkgs/by-name/tc/tcpkali/package.nix b/pkgs/by-name/tc/tcpkali/package.nix
deleted file mode 100644
index 36fda7cc2238..000000000000
--- a/pkgs/by-name/tc/tcpkali/package.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  autoreconfHook,
-  fetchFromGitHub,
-  bison,
-}:
-
-let
-  version = "1.1.1";
-in
-
-stdenv.mkDerivation rec {
-  pname = "tcpkali";
-  inherit version;
-  src = fetchFromGitHub {
-    owner = "machinezone";
-    repo = "tcpkali";
-    rev = "v${version}";
-    sha256 = "09ky3cccaphcqc6nhfs00pps99lasmzc2pf5vk0gi8hlqbbhilxf";
-  };
-  postPatch = ''
-    sed -i -e '/sys\/sysctl\.h/d' src/tcpkali_syslimits.c
-  '';
-  nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ bison ];
-  meta = {
-    description = "High performance TCP and WebSocket load generator and sink";
-    license = lib.licenses.bsd2;
-    inherit (src.meta) homepage;
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-    mainProgram = "tcpkali";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 11fe44b7a72b..a238e9cba996 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2641,6 +2641,7 @@ mapAliases {
   tclvfs = throw "'tclvfs' has been renamed to/replaced by 'tclPackages.tclvfs'"; # Converted to throw 2025-10-27
   tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
   tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
+  tcpkali = throw "tcpkali has been removed as its source code repository is gone"; # Added 2026-10-28
   tcptrace = throw "tcptrace has been removed as it was broken and upstream is gone"; # Added 2026-02-02
   tdesktop = throw "'tdesktop' has been renamed to/replaced by 'telegram-desktop'"; # Converted to throw 2025-10-27
   tdfgo = throw "'tdfgo' has been removed because it was removed from upstream"; # Added 2025-12-18
