From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] tfenv: add findutils to runtime PATH
Date: Tue, 19 May 2026 09:10:50 +0000
Message-ID: <521878.patch.30fbbf1cce7e@nixpkgs.nixlore.dev>
In-Reply-To: <521878@nixpkgs.nixlore.dev>
References: <521878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521878/commits/30fbbf1cce7e63ca14657816c8e9f0b3561dfbdd
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tfenv-use, tfenv-list and tfenv-version-name shell out to a literal
\\find, which is missing from coreutils. On a clean Nix-only PATH this
breaks `
tfenv use <version>` on both Linux and Darwin.
---
 pkgs/by-name/tf/tfenv/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tf/tfenv/package.nix b/pkgs/by-name/tf/tfenv/package.nix
index f71b678ee0b3..a642d1d14d43 100644
--- a/pkgs/by-name/tf/tfenv/package.nix
+++ b/pkgs/by-name/tf/tfenv/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   coreutils,
   curl,
+  findutils,
   gawk,
   gnugrep,
   gnused,
@@ -16,6 +17,7 @@ let
   runtimePath = lib.makeBinPath [
     coreutils
     curl
+    findutils
     gawk
     gnugrep
     gnused
