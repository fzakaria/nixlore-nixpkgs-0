From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nodejs: remove `npm` and `corepack` passthru
Date: Wed, 10 Jun 2026 10:09:46 +0000
Message-ID: <530296.patch.42214e85ea3e@nixpkgs.nixlore.dev>
In-Reply-To: <530296@nixpkgs.nixlore.dev>
References: <530296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530296/commits/42214e85ea3e65b70473f7fc7b1652b3f2c31f50
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The passthru has been added to give a migration path, but those outputs
were not present on the 25.11's `nodejs` derivation. Removing those
is helpful to use them to discriminate between the slim and non-slim
variants for derivations that accept one or the other.

(cherry picked from commit 3c9cf6210c625513e2b0f45cfe2e1b8bfd3bf1f2)
---
 pkgs/development/web/nodejs/symlink.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
index 538ac2311946..defbb3f088e8 100644
--- a/pkgs/development/web/nodejs/symlink.nix
+++ b/pkgs/development/web/nodejs/symlink.nix
@@ -44,6 +44,10 @@
                 "man"
                 "out"
                 "static"
+
+                # Filter out outputs that didn't exist on 25.11
+                "npm"
+                "corepack"
               ])
               && !(builtins.hasAttr name nodejs)
             ) (builtins.attrNames nodejs-slim)
