From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: 3.0.23 -> 3.0.23-2
Date: Tue, 23 Dec 2025 21:24:55 +0000
Message-ID: <473676.patch.7771511b45d6@nixpkgs.nixlore.dev>
In-Reply-To: <473676@nixpkgs.nixlore.dev>
References: <473676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473676/commits/7771511b45d6a33fca67201641bbafb7eeeefc08
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only non-CI fix is a minor one [1]. Since they seem to know better than to
retag now, let's try with the tag as rev again.

[1] https://code.videolan.org/videolan/vlc/-/commit/b7c75b0c9925847518913a946bc25516e9885ab4

(cherry picked from commit 767ae315abb1ab4a7dfb5da94b7b26722d3bec55)
---
 pkgs/by-name/vl/vlc/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index e3758a2e3f0e..3880b90314b7 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -103,15 +103,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "${optionalString onlyLibVLC "lib"}vlc";
-  version = "3.0.23";
+  version = "3.0.23-2";
 
   src = fetchFromGitLab {
     domain = "code.videolan.org";
     owner = "videolan";
     repo = "vlc";
-    # 3.0.23 was retagged (3697ebcb2716cb4f9c7824b11ce33afefb0212ab -> 578d28f6c9f2379164516e689418f92ac74a3445)
-    rev = "578d28f6c9f2379164516e689418f92ac74a3445";
-    hash = "sha256-/gopvzgtvbaIHq7VG8/edAelhSApQT7GxD5mN9nvfOw=";
+    rev = finalAttrs.version;
+    hash = "sha256-vg/kKNrIpGF7Olz8EiA1ZsW5SB4iHlvFbREDp4JokB0=";
   };
 
   depsBuildBuild = optionals waylandSupport [ pkg-config ];
