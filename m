From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pulumi-*: fix eval with non-default python
Date: Tue, 10 Nov 2026 21:12:30 +0000
Message-ID: <586297.rc4530603307@nixpkgs.nixlore.dev>
In-Reply-To: <586297.patch.f0183633d9f1@nixpkgs.nixlore.dev>
References: <586297@nixpkgs.nixlore.dev> <586297.patch.f0183633d9f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586297#discussion_r4530603307
X-GitHub-Login: pbsds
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

```suggestion
  pulumi-kubernetes = callPackage (pkgs.pulumiPackages.pulumi-kubernetes.override { inherit python3Packages; }).sdks.python.override { };
```
