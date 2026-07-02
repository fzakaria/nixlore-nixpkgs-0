From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: add smoke passthru test
Date: Thu, 02 Jul 2026 14:41:32 +0000
Message-ID: <534190.rc3513926618@nixpkgs.nixlore.dev>
In-Reply-To: <534190.patch.9d1bd7016c53@nixpkgs.nixlore.dev>
References: <534190@nixpkgs.nixlore.dev> <534190.patch.9d1bd7016c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534190#discussion_r3513926618
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix b/pkgs/applications/networking/cluster/helm/plugins/helm-unittest.nix
> @@ -46,6 +51,26 @@ buildGoModule {
> [...]
>    passthru = {
> +    tests.smoke =
> +      let
> +        helm = wrapHelm kubernetes-helm {
> +          plugins = [ finalAttrs.finalPackage ];
> +        };
> +      in
> +      runCommand "helm-unittest-plugin-smoke"

Should we prefer to run this locally?

```suggestion
      runCommandLocal "helm-unittest-plugin-smoke"
```
