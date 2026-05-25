From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tcpkali: drop
Date: Mon, 25 May 2026 08:25:06 +0000
Message-ID: <523922.patch.8df41830ade6@nixpkgs.nixlore.dev>
In-Reply-To: <523922@nixpkgs.nixlore.dev>
References: <523922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523922/commits/8df41830ade661d79f72b118ea64c175e73d23b7
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old repo: https://github.com/machinezone/tcpkali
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
index 3922d49e4229..12c351268ff7 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2661,6 +2661,7 @@ mapAliases {
   tclvfs = throw "'tclvfs' has been renamed to/replaced by 'tclPackages.tclvfs'"; # Converted to throw 2025-10-27
   tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
   tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
+  tcpkali = throw "'tcpkali' is unmaintained and has been removed"; # Added 2026-05-25
   tcptrace = throw "tcptrace has been removed as it was broken and upstream is gone"; # Added 2026-02-02
   tdesktop = throw "'tdesktop' has been renamed to/replaced by 'telegram-desktop'"; # Converted to throw 2025-10-27
   tdfgo = throw "'tdfgo' has been removed because it was removed from upstream"; # Added 2025-12-18
