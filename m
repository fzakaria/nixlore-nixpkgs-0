From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ddev: fix docker plugins patch
Date: Thu, 02 Apr 2026 16:23:10 +0000
Message-ID: <506055.patch.59c924f660d6@nixpkgs.nixlore.dev>
In-Reply-To: <506055@nixpkgs.nixlore.dev>
References: <506055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506055/commits/59c924f660d6830d2a6916d0c73bfc93ca71a12a
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dd/ddev/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dd/ddev/package.nix b/pkgs/by-name/dd/ddev/package.nix
index 4fa3e20b55da..865b4fb33021 100644
--- a/pkgs/by-name/dd/ddev/package.nix
+++ b/pkgs/by-name/dd/ddev/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
   };
 
   postPatch = ''
-    (cd vendor/github.com/docker/cli && patch ${./cli-system-plugin-dir-from-env.patch})
+    (cd vendor/github.com/docker/cli && patch -p1 < ${./cli-system-plugin-dir-from-env.patch})
   '';
 
   nativeBuildInputs = [
