From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchpijul: enable structuredAttrs
Date: Fri, 14 Aug 2026 20:26:51 +0000
Message-ID: <552755.patch.6badabe8c3a7@nixpkgs.nixlore.dev>
In-Reply-To: <552755@nixpkgs.nixlore.dev>
References: <552755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552755/commits/6badabe8c3a7dc3a18efe27d3b394f93b44ecfa6
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchpijul/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
index a5388d141375..8ac36764a736 100644
--- a/pkgs/build-support/fetchpijul/default.nix
+++ b/pkgs/build-support/fetchpijul/default.nix
@@ -33,6 +33,8 @@ lib.makeOverridable (
       ];
       strictDeps = true;
 
+      __structuredAttrs = true;
+
       dontUnpack = true;
       dontConfigure = true;
       dontBuild = true;
@@ -41,7 +43,7 @@ lib.makeOverridable (
         runHook preInstall
 
         success=
-        for remote in $remotes; do
+        for remote in "''${remotes[@]}"; do
           if
             pijul clone \
               ''${change:+--change "$change"} \
