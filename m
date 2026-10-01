From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-helm: Append `HELM_PLUGINS` ENV instead of overwriting it
Date: Thu, 01 Oct 2026 18:11:34 +0000
Message-ID: <569016.rc4158818227@nixpkgs.nixlore.dev>
In-Reply-To: <569016.patch.92ee9936f3a4@nixpkgs.nixlore.dev>
References: <569016@nixpkgs.nixlore.dev> <569016.patch.92ee9936f3a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569016#discussion_r4158818227
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/helm/wrapper.nix b/pkgs/applications/networking/cluster/helm/wrapper.nix
> @@ -30,7 +30,7 @@ let
>        # extra actions upon
>        postBuild = ''
>          wrapProgram "$out/bin/helm" \
> -          "--set" "HELM_PLUGINS" "${pluginsDir}" ${extraMakeWrapperArgs}
> +          "--set" "HELM_PLUGINS" "$HELM_PLUGINS:${pluginsDir}" ${extraMakeWrapperArgs}

```suggestion
          "--prefix" "HELM_PLUGINS" ":" "${pluginsDir}" ${extraMakeWrapperArgs}
```
