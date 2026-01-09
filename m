From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Inventree: init pkgs, modules
Date: Fri, 09 Jan 2026 13:51:19 +0000
Message-ID: <478011.rc2676268957@nixpkgs.nixlore.dev>
In-Reply-To: <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
References: <478011@nixpkgs.nixlore.dev> <478011.patch.9b846c356336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478011#discussion_r2676268957
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inventree/package.nix b/pkgs/by-name/in/inventree/package.nix
> @@ -0,0 +1,235 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +  doCheck = true;
> +  env = {
> +    DJANGO_SETTINGS_MODULE = "InvenTree.settings";
> +  };
> +  preCheck = ''

Since you are already overwriting checkPhase anyways, you might as well move all of the code you currently have in `preCheck` to `checkPhase`. That frees `preCheck` to be used by consumers.
