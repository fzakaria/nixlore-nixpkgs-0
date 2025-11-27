From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apple-sdk: drop `FamilyDisplayName`
Date: Thu, 27 Nov 2025 16:34:51 +0000
Message-ID: <465669.patch.50776d0e56eb@nixpkgs.nixlore.dev>
In-Reply-To: <465669@nixpkgs.nixlore.dev>
References: <465669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465669/commits/50776d0e56eb99bbe1401e13489091186dbd445e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The correct setting name is actually `PlatformFamilyDisplayName`, which
comes from the SDK in `SDKSettings.json`. It’s not part of `Info.plist`.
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
