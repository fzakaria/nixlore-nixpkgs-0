From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql_13: remove unused nix expression
Date: Fri, 21 Nov 2025 14:56:08 +0000
Message-ID: <463773.patch.359b5456448a@nixpkgs.nixlore.dev>
In-Reply-To: <463773@nixpkgs.nixlore.dev>
References: <463773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463773/commits/359b5456448a7d42b8f39813875933d3c4f2d97e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/13.nix | 15 ---------------
 1 file changed, 15 deletions(-)
 delete mode 100644 pkgs/servers/sql/postgresql/13.nix

diff --git a/pkgs/servers/sql/postgresql/13.nix b/pkgs/servers/sql/postgresql/13.nix
deleted file mode 100644
index 8f2892d4ee08..000000000000
--- a/pkgs/servers/sql/postgresql/13.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-import ./generic.nix {
-  version = "13.23";
-  rev = "refs/tags/REL_13_23";
-  hash = "sha256-GSIHFSt2wzaI3HkA3yX/gZZF+LKwODHYislagdhQjmE=";
-  muslPatches = {
-    disable-test-collate-icu-utf8 = {
-      url = "https://git.alpinelinux.org/aports/plain/main/postgresql13/disable-test-collate.icu.utf8.patch?id=69faa146ec9fff3b981511068f17f9e629d4688b";
-      hash = "sha256-jS/qxezaiaKhkWeMCXwpz1SDJwUWn9tzN0uKaZ3Ph2Y=";
-    };
-    dont-use-locale-a = {
-      url = "https://git.alpinelinux.org/aports/plain/main/postgresql13/dont-use-locale-a-on-musl.patch?id=69faa146ec9fff3b981511068f17f9e629d4688b";
-      hash = "sha256-fk+y/SvyA4Tt8OIvDl7rje5dLs3Zw+Ln1oddyYzerOo=";
-    };
-  };
-}
