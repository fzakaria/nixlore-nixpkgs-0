From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unixtools: enable strictDeps, enable structuredAttrs
Date: Fri, 20 Nov 2026 14:09:59 +0000
Message-ID: <590873.patch.afa5726174c9@nixpkgs.nixlore.dev>
In-Reply-To: <590873@nixpkgs.nixlore.dev>
References: <590873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590873/commits/afa5726174c9be1b094bdd3f601375d12dc03b1a
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/unixtools.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 46c177d97b2f..e49a5cb804db 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -37,6 +37,8 @@ let
     in
     runCommand "${cmd}-${provider.name}"
       {
+        strictDeps = true;
+        __structuredAttrs = true;
         meta = {
           mainProgram = cmd;
           priority = 10;
@@ -76,6 +78,8 @@ let
     runCommand pkgs.less.name
       {
         inherit (pkgs.less) version pname;
+        strictDeps = true;
+        __structuredAttrs = true;
         meta = {
           inherit (pkgs.less.meta) license;
         };
