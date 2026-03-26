From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] direnv: no external linkmode
Date: Thu, 26 Mar 2026 13:38:51 +0000
Message-ID: <503745.patch.9f3938f26fce@nixpkgs.nixlore.dev>
In-Reply-To: <503745@nixpkgs.nixlore.dev>
References: <503745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503745/commits/9f3938f26fce0dc2cca7f451594c48486142914b
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4fb16db2751d9c9e5f3512c697d2ac49d406789)
---
 pkgs/by-name/di/direnv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index dadf9c26a427..fe620538a47d 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -28,6 +28,13 @@ buildGoModule rec {
   # Build a static executable to avoid environment runtime impurities
   env.CGO_ENABLED = 0;
 
+  # With CGO disabled the internal linker is used by default; remove the
+  # explicit -linkmode=external flag from the Makefile which is incompatible
+  # with CGO_ENABLED=0 (see https://github.com/NixOS/nixpkgs/pull/486452)
+  postPatch = ''
+    substituteInPlace GNUmakefile --replace-fail " -linkmode=external" ""
+  '';
+
   # replace the build phase to use the GNUMakefile instead
   buildPhase = ''
     make BASH_PATH=$BASH_PATH
