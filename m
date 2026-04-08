From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.332.0 -> 2.333.1
Date: Wed, 08 Apr 2026 16:17:12 +0000
Message-ID: <506237.rc3052699154@nixpkgs.nixlore.dev>
In-Reply-To: <506237.patch.012d0dcd6eaa@nixpkgs.nixlore.dev>
References: <506237@nixpkgs.nixlore.dev> <506237.patch.012d0dcd6eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506237#discussion_r3052699154
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
> @@ -157,7 +157,9 @@ buildDotnetModule (finalAttrs: {
>  
>    doCheck = true;
>  
> +  # tests fail with sandboxing under darwin
>    __darwinAllowLocalNetworking = true;
> +  __noChroot = true;

This must be conditional on `isDarwin` and right now affects linux.
