From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mimalloc: enable strictDeps
Date: Sun, 11 Oct 2026 21:09:52 +0000
Message-ID: <572966.patch.3e4f337baff2@nixpkgs.nixlore.dev>
In-Reply-To: <572966@nixpkgs.nixlore.dev>
References: <572966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572966/commits/3e4f337baff211994c456fc540751d63b8cc330e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mimalloc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/mi/mimalloc/package.nix b/pkgs/by-name/mi/mimalloc/package.nix
index 5bedb5faa044..0cf24a7a4723 100644
--- a/pkgs/by-name/mi/mimalloc/package.nix
+++ b/pkgs/by-name/mi/mimalloc/package.nix
@@ -34,6 +34,9 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
   ];
+
+  strictDeps = true;
+
   cmakeFlags = lib.mapAttrsToList lib.cmakeBool {
     MI_INSTALL_TOPLEVEL = true;
     MI_SECURE = secureBuild;
