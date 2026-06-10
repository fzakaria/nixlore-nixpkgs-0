From: "Bad3r" <github@unsigned.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nemo-with-extensions: use replace-fail for service substitutions
Date: Wed, 10 Jun 2026 19:53:14 +0000
Message-ID: <530499.patch.c1553bff2be5@nixpkgs.nixlore.dev>
In-Reply-To: <530499@nixpkgs.nixlore.dev>
References: <530499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530499/commits/c1553bff2be56f30bedb9a5e51265ee9bcc30578
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper rewrites Nemo service files to point at the joined output.

Using --replace-fail keeps that build step from silently succeeding if Nemo changes those service files.

Validation:
- nix-build -A nemo -A nemo-with-extensions -A nemo-emblems -A nemo-fileroller \
  -A nemo-python -A nemo-preview -A nemo-seahorse --no-out-link
- git diff --check
---
 pkgs/by-name/ne/nemo-with-extensions/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/nemo-with-extensions/package.nix b/pkgs/by-name/ne/nemo-with-extensions/package.nix
index 03aa00431e99..f330d7556cda 100644
--- a/pkgs/by-name/ne/nemo-with-extensions/package.nix
+++ b/pkgs/by-name/ne/nemo-with-extensions/package.nix
@@ -51,7 +51,7 @@ symlinkJoin {
     do
       rm "$out/$file"
       substitute "${nemo}/$file" "$out/$file" \
-        --replace "${nemo}" "$out"
+        --replace-fail "${nemo}" "$out"
     done
   '';
 
