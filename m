From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 10 Aug 2026 17:38:49 +0000
Message-ID: <551143.rc3751905929@nixpkgs.nixlore.dev>
In-Reply-To: <551143.rc3750162253@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev> <551143.rc3750162253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#discussion_r3751905929
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
> @@ -131,41 +135,46 @@ let
> [...]
> -                                      -format {%Y-%m-%d %H:%M:%S} \
> -                                      -timezone :America/New_York]") > $out
> -      '';
> -    };
> -  };
> +    passthru =
> +      let
> +        libPrefix = "tcl${release}";

Thanks for the review. I can try to fix these two cross/Windows issues but maybe it makes more sense to add them to your https://github.com/NixOS/nixpkgs/pull/551123 PR instead? I don't have a Windows system to test on and this PR doesn't explicitly touch cross builds at all at the moment.
