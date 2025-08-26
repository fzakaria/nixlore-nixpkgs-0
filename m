From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python312Packages.pygls: unable to build
Date: Tue, 26 Aug 2025 06:18:04 +0000
Message-ID: <437024.c3222774028@nixpkgs.nixlore.dev>
In-Reply-To: <437024@nixpkgs.nixlore.dev>
References: <437024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437024#issuecomment-3222774028
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has temporarily fixed the issue:

```diff
diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 1fe85fb172..9ee56c3320 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -36,7 +36,17 @@
   ];
 
   propagatedBuildInputs = [
-    lsprotocol
+    (lsprotocol.overridePythonAttrs (old: {
+      version = "2023.0.1";
+
+      src = fetchFromGitHub {
+        owner = "microsoft";
+        repo = "lsprotocol";
+        tag = "2023.0.1";
+        hash = "sha256-PHjLKazMaT6W4Lve1xNxm6hEwqE3Lr2m5L7Q03fqb68=";
+      };
+
+    }))
     typeguard
   ];
```
