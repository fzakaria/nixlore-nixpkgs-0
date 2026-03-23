From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] direnv: no external linkmode
Date: Mon, 23 Mar 2026 23:44:23 +0000
Message-ID: <502861.patch.a4fb16db2751@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/a4fb16db2751d9c9e5f3512c697d2ac49d406789
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/direnv/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/di/direnv/package.nix b/pkgs/by-name/di/direnv/package.nix
index 97f11d335be6..096de4eec6a5 100644
--- a/pkgs/by-name/di/direnv/package.nix
+++ b/pkgs/by-name/di/direnv/package.nix
@@ -28,6 +28,13 @@ buildGoModule (finalAttrs: {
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
