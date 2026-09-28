From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dart_frog_cli
Date: Mon, 28 Sep 2026 13:54:57 +0000
Message-ID: <562947.c5871336193@nixpkgs.nixlore.dev>
In-Reply-To: <562947@nixpkgs.nixlore.dev>
References: <562947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562947#issuecomment-5871336193
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm this issue.

I got it to build successfully by removing `__structuredAttrs = true`

```
diff --git a/pkgs/by-name/da/dart_frog_cli/package.nix b/pkgs/by-name/da/dart_frog_cli/package.nix
index 8e34f206bf52..f0cda3cf0de1 100644
--- a/pkgs/by-name/da/dart_frog_cli/package.nix
+++ b/pkgs/by-name/da/dart_frog_cli/package.nix
@@ -9,7 +9,6 @@ buildDartApplication (finalAttrs: {
   pname = "dart_frog_cli";
   version = "1.2.14";

-  __structuredAttrs = true;
   strictDeps = true;

   src = fetchFromGitHub {
```

The issue is not specific to this package: `dart-sass` also fails to build with the same error. I think this may have to do with https://github.com/NixOS/nixpkgs/issues/205690
