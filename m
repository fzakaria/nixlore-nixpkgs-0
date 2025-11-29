From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] emacs: respect overrideAttrs when calculating melpaVersion
Date: Sat, 29 Nov 2025 21:42:45 +0000
Message-ID: <466392.patch.23c8e23e6df9@nixpkgs.nixlore.dev>
In-Reply-To: <466392@nixpkgs.nixlore.dev>
References: <466392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466392/commits/23c8e23e6df9b1e4fcd2df1f8a3c27c7baa318db
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes builds of: rtags, ac-rtags, company-rtags, flycheck-rtags,
helm-rtags, ivy-rtags and malinka.
---
 pkgs/applications/editors/emacs/build-support/melpa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
index e32fa2971070..2e1d5d1cbc06 100644
--- a/pkgs/applications/editors/emacs/build-support/melpa.nix
+++ b/pkgs/applications/editors/emacs/build-support/melpa.nix
@@ -110,7 +110,7 @@ lib.extendMkDerivation {
         args.melpaVersion or (
           let
             parsed =
-              lib.flip builtins.match version
+              lib.flip builtins.match finalAttrs.version
                 # match <version>-unstable-YYYY-MM-DD format
                 "^.*-unstable-([[:digit:]]{4})-([[:digit:]]{2})-([[:digit:]]{2})$";
             unstableVersionInNixFormat = parsed != null; # heuristics
