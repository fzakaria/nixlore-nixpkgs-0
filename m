From: "osnyx" <osnyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] github-runner: 2.332.0 -> 2.333.1
Date: Thu, 09 Apr 2026 10:32:54 +0000
Message-ID: <506237.rc3057145203@nixpkgs.nixlore.dev>
In-Reply-To: <506237.rc3052699154@nixpkgs.nixlore.dev>
References: <506237@nixpkgs.nixlore.dev> <506237.rc3052699154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506237#discussion_r3057145203
X-GitHub-Login: osnyx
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

Thanks. I actually thought about making this conditional, but then decided not to. Wrong decision in hindsight, as I did not have sandbox enforcing in mind.
