From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ycwd: 0-unstable-2025-07-09 -> 0-unstable-2026-05-10
Date: Thu, 28 May 2026 18:34:45 +0000
Message-ID: <525310.patch.57461046801b@nixpkgs.nixlore.dev>
In-Reply-To: <525310@nixpkgs.nixlore.dev>
References: <525310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525310/commits/57461046801b27ca95be2e47b3f5a08173ca49b3
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yc/ycwd/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/yc/ycwd/package.nix b/pkgs/by-name/yc/ycwd/package.nix
index 34fbe73dd2ff..52627bf0ebb7 100644
--- a/pkgs/by-name/yc/ycwd/package.nix
+++ b/pkgs/by-name/yc/ycwd/package.nix
@@ -2,20 +2,23 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 rustPlatform.buildRustPackage {
   pname = "ycwd";
-  version = "0-unstable-2025-07-09";
+  version = "0-unstable-2026-05-10";
 
   src = fetchFromGitHub {
     owner = "blinry";
     repo = "ycwd";
-    rev = "5676dafe3700ac76e071424a47407186a08d1c77";
-    hash = "sha256-HFRS+cNHKloASKXB/Tlrvpsmbg78V4lrNx9WehyzMxE=";
+    rev = "6e8b14be2ee1bf6194f69f9e127d21113656c345";
+    hash = "sha256-7NwMeH2QWNOUna/Zu0RGcfLzX/103rN+3xqyQXx+62c=";
   };
 
-  cargoHash = "sha256-HTlIcrn/QtyY2vLxfeC2RXD1mniWYE7m/rV1QBI4PZc=";
+  cargoHash = "sha256-gZpLBsS6b7l5EkPvn5CHqlwfZvKKLIZFMEC51T9GQFU=";
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "Helps replace xcwd on Wayland compositors";
