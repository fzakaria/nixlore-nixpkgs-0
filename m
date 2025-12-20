From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: 3.0.22 -> 3.0.23
Date: Sat, 20 Dec 2025 16:14:19 +0000
Message-ID: <472739.patch.3ac3835f1cf3@nixpkgs.nixlore.dev>
In-Reply-To: <472739@nixpkgs.nixlore.dev>
References: <472739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472739/commits/3ac3835f1cf3829de253d683cd299717e724dc73
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changelog: https://code.videolan.org/videolan/vlc/-/raw/3.0.23/NEWS

(cherry picked from commit 981aca6d47e3b9b3bf516eff63af3d0270a4784f)
---
 pkgs/by-name/vl/vlc/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index d95ae06be8f2..e3758a2e3f0e 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -103,14 +103,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
-  version = "3.0.22";
+  version = "3.0.23";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "vlc";
-    rev = finalAttrs.version;
-    hash = "sha256-EI8w8Nep8Vhgp+5wKOdtbFHiSkURnGqb/AjTfELTq1w=";
+    # 3.0.23 was retagged (3697ebcb2716cb4f9c7824b11ce33afefb0212ab -> 578d28f6c9f2379164516e689418f92ac74a3445)
+    rev = "578d28f6c9f2379164516e689418f92ac74a3445";
+    hash = "sha256-/gopvzgtvbaIHq7VG8/edAelhSApQT7GxD5mN9nvfOw=";
   };
 
   depsBuildBuild = optionals waylandSupport [ pkg-config ];
