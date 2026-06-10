From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Wed, 10 Jun 2026 16:39:32 +0000
Message-ID: <529920.rc3389949846@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383192166@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383192166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3389949846
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix b/pkgs/by-name/pa/packer/extra/mk-packer-plugin.nix
> @@ -0,0 +1,74 @@
> [...]
> +      apiVersion ? "x5.0",
> +      ...
> +    }@prevAttrs:
> +    let
> +      src = finalAttrs.src;
> +      _ = lib.assertMsg (
> +        src ? repo && src ? owner && src ? githubBase
> +      ) "mk-packer-plugin: fetchFromGitHub is currently the only supported fetcher";

Yes, but the issue is that Packer expects plugins to be published on GitHub (see https://developer.hashicorp.com/packer/docs/plugins/creation#creating-a-github-release). There are two aspects where this matters.

First, plugins are expected to reside in the following path:
`$PACKER_PLUGIN_ROOT/github.com/$USER/$REPO`

Second, to use a plugin, we have to define it in the Packer configuration. In that definition, we need to specify the source URL of the plugin, which appears to expect a GitHub repository URL.
