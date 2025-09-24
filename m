From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux-pam: fix LLVM builds
Date: Wed, 24 Sep 2025 16:37:45 +0000
Message-ID: <445833.patch.c7ecb796f851@nixpkgs.nixlore.dev>
In-Reply-To: <445833@nixpkgs.nixlore.dev>
References: <445833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445833/commits/c7ecb796f851541ea6b14b5d51ecaae15864914b
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-pam/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index dc1d0bffdb37..48884ad05266 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -90,6 +90,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Remove when >1.7.1
+  NIX_LDFLAGS = lib.optionalString (
+    stdenv.cc.bintools.isLLVM && lib.versionAtLeast stdenv.cc.bintools.version "17"
+  ) "--undefined-version";
+
   mesonAutoFeatures = "auto";
   mesonFlags = [
     (lib.mesonEnable "logind" withLogind)
