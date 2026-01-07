From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/rancher: merge auto deploy and configuration tests
Date: Wed, 07 Jan 2026 16:10:03 +0000
Message-ID: <476577.rc2669079044@nixpkgs.nixlore.dev>
In-Reply-To: <476577.patch.3b4472e73c9e@nixpkgs.nixlore.dev>
References: <476577@nixpkgs.nixlore.dev> <476577.patch.3b4472e73c9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476577#discussion_r2669079044
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/rancher/auto-deploy.nix b/nixos/tests/rancher/auto-deploy.nix
> @@ -98,36 +157,125 @@ in
> [...]
>                  restartPolicy = "OnFailure";
>                };
>              };
>            };
>          };
> +        autoDeployCharts = {
> +          # regular test chart that should get installed
> +          hello = testChart;

This conflicts with the `hello` raw manifest, both in the manifest name (since charts and manifests all end up in the same `/var/lib` dir) and in the later checks that both wait for `job/hello`.

I think we should also name the charts and manifests differently in general so stuff like this doesn't happen, e.g. `chart-disabled` x `manifest-absent`.
