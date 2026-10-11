From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] redumper: use `llvmPackages.stdenv.mkDerivation`
Date: Sun, 11 Oct 2026 12:15:25 +0000
Message-ID: <572787.patch.2572f308f30c@nixpkgs.nixlore.dev>
In-Reply-To: <572787@nixpkgs.nixlore.dev>
References: <572787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572787/commits/2572f308f30c544c86295a8920198539b4a29777
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/redumper/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/redumper/package.nix b/pkgs/by-name/re/redumper/package.nix
index 56f80ca49182..fdb88d385b7f 100644
--- a/pkgs/by-name/re/redumper/package.nix
+++ b/pkgs/by-name/re/redumper/package.nix
@@ -10,8 +10,7 @@
   versionCheckHook,
 }:
 
-# redumper is using C++ modules, this requires latest C++20 compiler and build tools
-llvmPackages.libcxxStdenv.mkDerivation (finalAttrs: {
+llvmPackages.stdenv.mkDerivation (finalAttrs: {
   pname = "redumper";
   version = "770";
 
