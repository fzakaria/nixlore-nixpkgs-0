From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concord-tui: init at 2.2.2
Date: Thu, 18 Jun 2026 04:03:47 +0000
Message-ID: <525608.rc3432923285@nixpkgs.nixlore.dev>
In-Reply-To: <525608.rc3429211254@nixpkgs.nixlore.dev>
References: <525608@nixpkgs.nixlore.dev> <525608.rc3429211254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525608#discussion_r3432923285
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  meta = {
> +    description = "Feature-rich TUI client for Discord, written in Rust";
> +    homepage = "https://github.com/chojs23/concord";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ Simon-Weij ];
> +    platforms = lib.platforms.linux;

it does build there: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/27735310689/job/82050813068

and needs local networking in Darwin sandbox for [that one test](https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/27734741436/job/82049111498#step:5:3554) that needs it (Nix(pkgs) disables it by default):
```diff
@@ -32,6 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cmake
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   __structuredAttrs = true;
 
   meta = {
@@ -39,7 +41,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/chojs23/concord";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ Simon-Weij ];
-    platforms = lib.platforms.linux;
     mainProgram = "concord";
   };
 })
```
