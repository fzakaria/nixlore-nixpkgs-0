From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.71.0 -> 1.73.0
Date: Sat, 14 Feb 2026 11:31:47 +0000
Message-ID: <490331.c3901734059@nixpkgs.nixlore.dev>
In-Reply-To: <490331@nixpkgs.nixlore.dev>
References: <490331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490331#issuecomment-3901734059
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like build is OK with pnpm 10:
```diff
diff --git i/pkgs/by-name/au/autobrr/package.nix w/pkgs/by-name/au/autobrr/package.nix
index d71dc0d7b649..43c240fb528a 100644
--- i/pkgs/by-name/au/autobrr/package.nix
+++ w/pkgs/by-name/au/autobrr/package.nix
@@ -6,7 +6,7 @@
   stdenvNoCC,
   nix-update-script,
   nodejs,
-  pnpm_9,
+  pnpm,
   fetchPnpmDeps,
   pnpmConfigHook,
   typescript,
@@ -30,7 +30,7 @@ let
     nativeBuildInputs = [
       nodejs
       pnpmConfigHook
-      pnpm_9
+      pnpm
       typescript
     ];

@@ -43,9 +43,8 @@ let
         src
         sourceRoot
         ;
-      pnpm = pnpm_9;
-      fetcherVersion = 1;
-      hash = "sha256-r7FAqB/V7fs+Exbl8iz53sLKpNGR9B/P3mlMnwuQUJo=";
+      fetcherVersion = 3;
+      hash = "sha256-2medzt9mraxB+ZmyHL3cSyFEQh3k2NnMookHqE1S51o=";
     };

     postBuild = ''

```
