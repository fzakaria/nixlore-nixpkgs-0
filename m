From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: drop `FamilyDisplayName`
Date: Sat, 20 Dec 2025 18:17:43 +0000
Message-ID: <472778.patch.6d36c44ca1a7@nixpkgs.nixlore.dev>
In-Reply-To: <472778@nixpkgs.nixlore.dev>
References: <472778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472778/commits/6d36c44ca1a7f00f2171286c516aae042511c1b2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct setting name is actually `PlatformFamilyDisplayName`, which
comes from the SDK in `SDKSettings.json`. It’s not part of `Info.plist`.

(cherry picked from commit 50776d0e56eb99bbe1401e13489091186dbd445e)
---
 pkgs/by-name/ap/apple-sdk/common/plists.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ap/apple-sdk/common/plists.nix b/pkgs/by-name/ap/apple-sdk/common/plists.nix
index 70184d89429b..a79581e7767d 100644
--- a/pkgs/by-name/ap/apple-sdk/common/plists.nix
+++ b/pkgs/by-name/ap/apple-sdk/common/plists.nix
@@ -16,7 +16,6 @@ let
       STRIP_PNG_TEXT = "NO";
     };
     Description = if stdenvNoCC.hostPlatform.isMacOS then "macOS" else "iOS";
-    FamilyDisplayName = Description;
     FamilyIdentifier = lib.toLower xcodePlatform;
     FamilyName = Description;
     Identifier = CFBundleIdentifier;
