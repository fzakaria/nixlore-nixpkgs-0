From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Fri, 04 Dec 2026 11:33:31 +0000
Message-ID: <432725.rc4799236219@nixpkgs.nixlore.dev>
In-Reply-To: <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev> <432725.patch.54bdb7790a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#discussion_r4799236219
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  gz-cmake,
> +  lib,
> +  nix-update-script,
> +  ruby,
> +  stdenv,
> +  testers,
> +  versionCheckHook,
> +}:

It is very uncommon to sort these attributes this way. I understand this is sorted alphabetically, but using the following is much more common, and makes it easier to read what actual inputs are used for it:


```suggestion
{
  lib,
  stdenv,
  fetchFromGitHub,
  
  # native
  cmake,
  ruby,
    
  # buildInputs
  gz-cmake,

  # tests
  ctestCheckHook,
  versionCheckHook,

  # passthru
  nix-update-script,
  testers,
}:
```

Note that `gz-cmake` _feels_ sounds like more of a native build input to me.
