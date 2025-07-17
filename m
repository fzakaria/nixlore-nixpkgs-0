From: "Ashish SHUKLA" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foot: specify path to utmp helper
Date: Thu, 17 Jul 2025 10:36:20 +0000
Message-ID: <426058.patch.ae5fbc54a213@nixpkgs.nixlore.dev>
In-Reply-To: <426058@nixpkgs.nixlore.dev>
References: <426058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426058/commits/ae5fbc54a2130aa9249984df294017754d8def52
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foot/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fo/foot/package.nix b/pkgs/by-name/fo/foot/package.nix
index 7a4e90148999..510c5f868359 100644
--- a/pkgs/by-name/fo/foot/package.nix
+++ b/pkgs/by-name/fo/foot/package.nix
@@ -24,6 +24,7 @@
   # for clang stdenv check
   foot,
   llvmPackages,
+  utempterPath ? "/run/wrappers/bin/utempter",
 }:
 
 let
@@ -163,6 +164,7 @@ stdenv.mkDerivation {
     "-Dsystemd-units-dir=${placeholder "out"}/lib/systemd/user"
     # Especially -Wunused-command-line-argument is a problem with clang
     "-Dwerror=false"
+    "-Dutmp-default-helper-path=${utempterPath}"
   ];
 
   # build and run binary generating PGO profiles,
