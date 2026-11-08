From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: add updateScript
Date: Sun, 08 Nov 2026 08:02:36 +0000
Message-ID: <583410.rc4505503880@nixpkgs.nixlore.dev>
In-Reply-To: <583410.patch.fb903ce1f9fb@nixpkgs.nixlore.dev>
References: <583410@nixpkgs.nixlore.dev> <583410.patch.fb903ce1f9fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583410#discussion_r4505503880
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goreleaser/package.nix b/pkgs/by-name/go/goreleaser/package.nix
> @@ -52,10 +53,13 @@ buildGo127Module (finalAttrs: {
> [...]
> 
> -  passthru.tests.version = testers.testVersion {
> -    package = goreleaser;
> -    command = "goreleaser -v";
> -    inherit (finalAttrs) version;
> +  passthru = {
> +    tests.version = testers.testVersion {
> +      package = goreleaser;

```suggestion
      package = finalAttrs.finalPackage;
```
