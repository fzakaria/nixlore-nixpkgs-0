From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] level-zero: `__structuredAttrs` & `strictDeps`
Date: Thu, 12 Nov 2026 20:33:37 +0000
Message-ID: <587363.patch.45c6c63fcc34@nixpkgs.nixlore.dev>
In-Reply-To: <587363@nixpkgs.nixlore.dev>
References: <587363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587363/commits/45c6c63fcc34b6c0e464e8b27dbbb7f1c43fccdc
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not change the output (modulo path)
---
 pkgs/by-name/le/level-zero/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/le/level-zero/package.nix b/pkgs/by-name/le/level-zero/package.nix
index 01b9de3729f6..b59232d07738 100644
--- a/pkgs/by-name/le/level-zero/package.nix
+++ b/pkgs/by-name/le/level-zero/package.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-YX+fE+FXMQlml2H5oGOOJMy9ESM042EvRO/n0QLouWQ=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   patches = [
     # The loader checks for drivers in fixed directories before dlopen, ignoring RUNPATH
     ./search-run-opengl-driver.patch
