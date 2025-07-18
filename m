From: "Holly Montalvo" <iam@hollylotor.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkoma-admin-fe: add distutils to build inputs
Date: Fri, 18 Jul 2025 05:13:49 +0000
Message-ID: <426287.patch.567483364127@nixpkgs.nixlore.dev>
In-Reply-To: <426287@nixpkgs.nixlore.dev>
References: <426287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426287/commits/5674833641272ec38b5aa0cd8eac8b68c8227698
X-GitHub-Login: BlueRaccoonTech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that admin-fe fails to build, and it appears to be because python3 doesn't include distutils by default anymore. I've explicitly added it, which appears to fix the build failures.
---
 pkgs/by-name/ak/akkoma-admin-fe/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
index 5560eefa7f8b..06977acc0448 100644
--- a/pkgs/by-name/ak/akkoma-admin-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   git,
   python3,
+  python3Packages,
   pkg-config,
   libsass,
   nix-update-script,
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
     pkg-config
     python3
+    python3Packages.distutils
     git
     libsass
   ] ++ lib.optional stdenv.hostPlatform.isDarwin xcbuild;
