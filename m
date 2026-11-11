From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi-*: fix eval with non-default python
Date: Wed, 11 Nov 2026 02:57:13 +0000
Message-ID: <586297.rc4533409040@nixpkgs.nixlore.dev>
In-Reply-To: <586297.rc4530603307@nixpkgs.nixlore.dev>
References: <586297@nixpkgs.nixlore.dev> <586297.rc4530603307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586297#discussion_r4533409040
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -14362,21 +14362,23 @@ self: super: with self; {
> [...]
>  
> -  pulumi-hcloud = pkgs.pulumiPackages.pulumi-hcloud.sdks.python;
> +  pulumi-hcloud = callPackage pkgs.pulumiPackages.pulumi-hcloud.sdks.python.override { };
>  
> -  pulumi-kubernetes = pkgs.pulumiPackages.pulumi-kubernetes.sdks.python;
> +  pulumi-kubernetes =
> +    (callPackage pkgs.pulumiPackages.pulumi-kubernetes.sdks.python.override { }).overridePythonAttrs
> +      { dependencies = [ requests ]; };

Applied this change!
