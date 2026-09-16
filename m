From: "stefanboca" <stefanboca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kotonoha: 0.2.1 -> 0.2.3
Date: Wed, 16 Sep 2026 04:16:42 +0000
Message-ID: <561087.c5691954968@nixpkgs.nixlore.dev>
In-Reply-To: <561087@nixpkgs.nixlore.dev>
References: <561087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561087#issuecomment-5691954968
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why the custom update script is necessary? I just tried `nix-update kotonoha` and `nix-shell maintainers/scripts/update.nix --argstr package kotonoha` on master and they both produced the following diff:
```diff
diff --git a/pkgs/by-name/ko/kotonoha/package.nix b/pkgs/by-name/ko/kotonoha/package.nix
index 3229209899..a7f79bf5a0 100644
--- a/pkgs/by-name/ko/kotonoha/package.nix
+++ b/pkgs/by-name/ko/kotonoha/package.nix
@@ -14,7 +14,7 @@

 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "kotonoha";
-  version = "0.2.1";
+  version = "0.2.3";
   pyproject = true;
   __structuredAttrs = true;

@@ -22,7 +22,7 @@
     owner = "locez";
     repo = "kotonoha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vym24/K7K4vVFzGnNTCasLkZirsqLRuMNe+vtlDglPQ=";
+    hash = "sha256-17NDzRpLFV1P31Uk0DouhV5i9HdMoCQhsH4vD3MZJYc=";
   };

   build-system = [ python3Packages.scikit-build-core ];
```
