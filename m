From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kemai: fix build with magic-enum 0.10.0
Date: Fri, 04 Dec 2026 14:43:03 +0000
Message-ID: <597524.patch.b5318f57b13f@nixpkgs.nixlore.dev>
In-Reply-To: <597524@nixpkgs.nixlore.dev>
References: <597524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597524/commits/b5318f57b13fef241af83cd542935166b6485f47
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ke/kemai/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ke/kemai/package.nix b/pkgs/by-name/ke/kemai/package.nix
index 895f16fe3afa..612879ede679 100644
--- a/pkgs/by-name/ke/kemai/package.nix
+++ b/pkgs/by-name/ke/kemai/package.nix
@@ -49,6 +49,10 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
 
+  # QJsonValue::Undefined (0x80) is outside magic_enum's default [-128, 127] range,
+  # which is a hard error since magic-enum 0.10.0
+  env.NIX_CFLAGS_COMPILE = "-DMAGIC_ENUM_RANGE_MAX=128";
+
   cmakeFlags = [
     (lib.cmakeBool "KEMAI_ENABLE_UPDATE_CHECK" false)
     (lib.cmakeBool "KEMAI_BUILD_LOCAL_DEPENDENCIES" false)
