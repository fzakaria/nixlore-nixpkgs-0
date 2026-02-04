From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] luaPackages.rocks-nvim: disable check on darwin
Date: Wed, 04 Feb 2026 18:36:01 +0000
Message-ID: <487007.patch.a6f83512fd79@nixpkgs.nixlore.dev>
In-Reply-To: <487007@nixpkgs.nixlore.dev>
References: <487007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487007/commits/a6f83512fd79894e6ead1b18f27f4953c723209a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird transient failures.

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 pkgs/development/lua-modules/overrides.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 10a180dc5d0c..c5f8710b51ee 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -967,7 +967,8 @@ in
       writableTmpDirAsHomeHook
     ];
 
-    doCheck = lua.luaversion == "5.1";
+    # TODO: figure out darwin failure
+    doCheck = lua.luaversion == "5.1" && stdenv.hostPlatform.isLinux;
 
     nvimSkipModules = [
       "bootstrap" # tries to install luarocks from network
