From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc-unwrapped: enable __structuredAttrs
Date: Thu, 30 Apr 2026 22:08:16 +0000
Message-ID: <515205.patch.3f383823068f@nixpkgs.nixlore.dev>
In-Reply-To: <515205@nixpkgs.nixlore.dev>
References: <515205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515205/commits/3f383823068f0994e15a2437f7e4596fda2fb45e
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
