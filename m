From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] foxdot: migrate to by-name
Date: Sat, 17 Oct 2026 11:36:54 +0000
Message-ID: <575218.patch.d0b68a4e8156@nixpkgs.nixlore.dev>
In-Reply-To: <575218@nixpkgs.nixlore.dev>
References: <575218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575218/commits/d0b68a4e8156ddc9bff374973c531008689c924a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foxdot/package.nix | 1 +
 pkgs/top-level/all-packages.nix    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/fo/foxdot/package.nix

diff --git a/pkgs/by-name/fo/foxdot/package.nix b/pkgs/by-name/fo/foxdot/package.nix
new file mode 100644
index 000000000000..dd3932a21fed
--- /dev/null
+++ b/pkgs/by-name/fo/foxdot/package.nix
@@ -0,0 +1 @@
+{ python3Packages }: python3Packages.toPythonApplication python3Packages.foxdot
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1d79f7f813d..b364ab3ecb3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1242,8 +1242,6 @@ with pkgs;
     forPlatform = stdenv.targetPlatform; # offset by 1 so it works in nativeBuildInputs
   };
 
-  foxdot = with python3Packages; toPythonApplication foxdot;
-
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
   gams = callPackage ../tools/misc/gams (config.gams or { });
