From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfutil: fix eval on unsupported systems
Date: Fri, 28 Aug 2026 08:14:40 +0000
Message-ID: <557300.patch.d2367eb0dd1a@nixpkgs.nixlore.dev>
In-Reply-To: <557300@nixpkgs.nixlore.dev>
References: <557300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557300/commits/d2367eb0dd1ac56733706c76b4abda4254bf1cf8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 1db91763847e..de85f7827195 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -21,8 +21,7 @@
 
 let
   sources = import ./source.nix;
-  platformSources =
-    sources.${stdenvNoCC.system} or (throw "unsupported platform ${stdenvNoCC.system}");
+  platformSources = sources.${stdenvNoCC.system} or sources.x86_64-linux;
 
   sharedMeta = {
     description = "CLI tool for managing Nordic Semiconductor devices";
