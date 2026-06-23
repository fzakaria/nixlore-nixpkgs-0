From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packer: add withPlugins
Date: Tue, 23 Jun 2026 11:31:04 +0000
Message-ID: <529920.rc3459351444@nixpkgs.nixlore.dev>
In-Reply-To: <529920.rc3383192166@nixpkgs.nixlore.dev>
References: <529920@nixpkgs.nixlore.dev> <529920.rc3383192166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529920#discussion_r3459351444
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

@balsoft good point, added, let me know if something isn't clear in the comment
