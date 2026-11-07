From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodejs: add `strictDeps` and `__structuredAttrs`
Date: Sat, 07 Nov 2026 09:35:02 +0000
Message-ID: <584352.patch.e61806045122@nixpkgs.nixlore.dev>
In-Reply-To: <584352@nixpkgs.nixlore.dev>
References: <584352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584352/commits/e618060451220ec0c0ca9512351f2227f30b0036
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/nodejs/symlink.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/web/nodejs/symlink.nix b/pkgs/development/web/nodejs/symlink.nix
index 34d919b20f46..053080f0bcf5 100644
--- a/pkgs/development/web/nodejs/symlink.nix
+++ b/pkgs/development/web/nodejs/symlink.nix
@@ -36,6 +36,9 @@ in
     nodejs-slim.npm
   ]
   ++ lib.optional (builtins.hasAttr "corepack" nodejs-slim) nodejs-slim.corepack;
+
+  strictDeps = true;
+  __structuredAttrs = true;
 }).overrideAttrs
   (nodejs: {
     passthru =
