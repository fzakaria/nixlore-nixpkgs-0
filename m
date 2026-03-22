From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support/node/import-npm-lock: use printf instead of echo
Date: Sun, 22 Mar 2026 12:05:29 +0000
Message-ID: <502187.patch.d997cac9c23a@nixpkgs.nixlore.dev>
In-Reply-To: <502187@nixpkgs.nixlore.dev>
References: <502187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502187/commits/d997cac9c23af20840f2a936fca9db7d39ac2e02
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a shell builtin and is safer when dealing with large inputs:
it avoids possible 'argument list too long' errors.
---
 pkgs/build-support/node/import-npm-lock/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/node/import-npm-lock/default.nix b/pkgs/build-support/node/import-npm-lock/default.nix
index 409ab3999134..22cf37e0e1bb 100644
--- a/pkgs/build-support/node/import-npm-lock/default.nix
+++ b/pkgs/build-support/node/import-npm-lock/default.nix
@@ -220,8 +220,8 @@ lib.fix (self: {
           (
             if __structuredAttrs then
               ''
-                echo -n "$package" > package.json
-                echo -n "$packageLock" > package-lock.json
+                printf "%s" "$package" > package.json
+                printf "%s" "$packageLock" > package-lock.json
               ''
             else
               ''
