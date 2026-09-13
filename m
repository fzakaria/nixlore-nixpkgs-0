From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/39] quickgui: modernize
Date: Sun, 13 Sep 2026 16:10:53 +0000
Message-ID: <562933.patch.fae219a8b26c@nixpkgs.nixlore.dev>
In-Reply-To: <562933@nixpkgs.nixlore.dev>
References: <562933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562933/commits/fae219a8b26c16c2a9dee08bf293ae3b7f6ca696
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quickgui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qu/quickgui/package.nix b/pkgs/by-name/qu/quickgui/package.nix
index 35239765df93..5179fccb9df0 100644
--- a/pkgs/by-name/qu/quickgui/package.nix
+++ b/pkgs/by-name/qu/quickgui/package.nix
@@ -6,13 +6,13 @@
   flutter332,
   quickemu,
 }:
-flutter332.buildFlutterApplication rec {
+flutter332.buildFlutterApplication (finalAttrs: {
   pname = "quickgui";
   version = "1.2.10";
   src = fetchFromGitHub {
     owner = "quickemu-project";
     repo = "quickgui";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-M2Qy66RqsjXg7ZpHwaXCN8qXRIsisnIyaENx3KqmUfQ=";
   };
 
@@ -65,4 +65,4 @@ flutter332.buildFlutterApplication rec {
     platforms = [ "x86_64-linux" ];
     mainProgram = "quickgui";
   };
-}
+})
