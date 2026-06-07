From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] pkgs.formats.nixConf: use package from lib.types explicitly
Date: Sun, 07 Jun 2026 12:52:22 +0000
Message-ID: <529122.patch.f214820f08e0@nixpkgs.nixlore.dev>
In-Reply-To: <529122@nixpkgs.nixlore.dev>
References: <529122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529122/commits/f214820f08e0771b518cbac000189cf6218f653d
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was actually being set to the package attribute for the function,
which is definitely not what we want.
---
 pkgs/pkgs-lib/formats.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 7639c62ea43e..272099653b3c 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -837,7 +837,7 @@ optionalAttrs allowAliases aliases
             float
             str
             path
-            package
+            types.package
           ]);
         in
         attrsOf atomType;
