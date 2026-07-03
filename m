From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes-helmPlugins.helm-unittest: add smoke passthru test
Date: Fri, 03 Jul 2026 00:32:11 +0000
Message-ID: <534190.rc3516774205@nixpkgs.nixlore.dev>
In-Reply-To: <534190.rc3513926618@nixpkgs.nixlore.dev>
References: <534190@nixpkgs.nixlore.dev> <534190.rc3513926618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534190#discussion_r3516774205
X-GitHub-Login: booxter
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

I don't know why we would necessarily want but I'm happy to learn otherwise. Let me know.
