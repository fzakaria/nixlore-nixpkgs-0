From: "jalaziz" <jalaziz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-mockery{,_2}: use buildGo127Module
Date: Fri, 25 Sep 2026 18:48:41 +0000
Message-ID: <565040.rc4107641689@nixpkgs.nixlore.dev>
In-Reply-To: <565040.rc4103336573@nixpkgs.nixlore.dev>
References: <565040@nixpkgs.nixlore.dev> <565040.rc4103336573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565040#discussion_r4107641689
X-GitHub-Login: jalaziz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-mockery_2/package.nix b/pkgs/by-name/go/go-mockery_2/package.nix
> @@ -1,14 +1,17 @@
> [...]
>    gotestsum,
> -  getent,
> +  lib,
> +  versionCheckHook,
>  }:
>  
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

It's not unchanged. It was [updated to support 1.27 recently](https://github.com/vektra/mockery/commit/2398be6b3ae72677428ff38237412399eea7c930).

Building with the latest version of Go ensures it can generate mocks for programs generated with newer version of Go. That's different than the minimum version that can be used to compile Mockery (which is 1.25.0). If you don't.

Basically, if it's not built with the latest version of Go, it cannot generate mocks for code that leverages the latest version of Go.

This shows up as very odd errors (see https://github.com/vektra/mockery/issues/1171).

If you notice, even on the V2 branch, the `go.work` is set to 1.27.0. So it's expecting to be build with a 1.27 toolchain but it's minimal language compatibility version is 1.25.0.
