From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gcc-unwrapped: enable __structuredAttrs
Date: Thu, 30 Apr 2026 23:24:28 +0000
Message-ID: <515233.patch.0d6c0dc34772@nixpkgs.nixlore.dev>
In-Reply-To: <515233@nixpkgs.nixlore.dev>
References: <515233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515233/commits/0d6c0dc3477264bf8a08d4262edc81c1f3950189
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows spaces in configure flags. These are necessary for flags like:
- enable-cxx-flags
- with-specs
---
 pkgs/development/compilers/gcc/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index f7a19a73673b..fa2c3c2f978e 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -223,6 +223,8 @@ pipe
 
       inherit patches;
 
+      __structuredAttrs = true;
+
       outputs = [
         "out"
         "man"
