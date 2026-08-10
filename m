From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] tcl*: enable strictDeps and structuredAttrs, modernize
Date: Mon, 10 Aug 2026 13:58:51 +0000
Message-ID: <551143.rc3750162253@nixpkgs.nixlore.dev>
In-Reply-To: <551143.patch.8f39f938d630@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev> <551143.patch.8f39f938d630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143#discussion_r3750162253
X-GitHub-Login: greg-hellings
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

This will run afoul of the same issue I found while cross building. It will generate `tcl8.6` or similar, but the proper value should be `tcl86` on Windows.
