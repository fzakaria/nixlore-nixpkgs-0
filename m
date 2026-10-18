From: "Merrkry" <merrkry@tsubasa.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] t3code: use home as the desktop backend working directory
Date: Sun, 18 Oct 2026 17:26:42 +0000
Message-ID: <575673.patch.749842e58dc5@nixpkgs.nixlore.dev>
In-Reply-To: <575673@nixpkgs.nixlore.dev>
References: <575673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575673/commits/749842e58dc57ac1caceadcdcfd64de62ef9c84b
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The desktop wrapper loads an application directory with generic Electron,
which reports isPackaged=false. Upstream consequently starts the backend
in the read-only Nix store application root. This also becomes the default
directory for backend operations that fall back to the process cwd.

Patch backendCwd during packaging to use the user's home directory, as
upstream's packaged releases do. Keep application and server paths intact.

Assisted-by: Codex (gpt-6.1-sol)
---
 pkgs/by-name/t3/t3code/unwrapped.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/t3/t3code/unwrapped.nix b/pkgs/by-name/t3/t3code/unwrapped.nix
index 9eda7a3fe6e1..cb31a8dcb8d2 100644
--- a/pkgs/by-name/t3/t3code/unwrapped.nix
+++ b/pkgs/by-name/t3/t3code/unwrapped.nix
@@ -52,6 +52,12 @@ stdenv.mkDerivation (
     };
 
     postPatch = ''
+      # Generic Electron treats this store installation as unpackaged, so the
+      # backend would otherwise use the read-only application root as its cwd.
+      substituteInPlace apps/desktop/src/app/DesktopEnvironment.ts \
+        --replace-fail 'backendCwd: input.isPackaged ? homeDirectory : appRoot,' \
+                       'backendCwd: homeDirectory,'
+
       substituteInPlace apps/web/vite.config.ts \
         --replace-fail 'const host = explicitHost || "localhost";' \
                        'const host = explicitHost || "127.0.0.1";'
