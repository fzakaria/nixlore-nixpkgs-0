From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zapzap: add Hunspell dictionaries for spellcheck
Date: Tue, 21 Jul 2026 13:47:22 +0000
Message-ID: <544093.rc3622679243@nixpkgs.nixlore.dev>
In-Reply-To: <544093.patch.6f508907ef5e@nixpkgs.nixlore.dev>
References: <544093@nixpkgs.nixlore.dev> <544093.patch.6f508907ef5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544093#discussion_r3622679243
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/za/zapzap/package.nix b/pkgs/by-name/za/zapzap/package.nix
> @@ -4,8 +4,23 @@
> [...]
> +  ],
>  }:
>  
> +let
> +  qtwebengineDictionaries = runCommand "zapzap-qtwebengine-dictionaries" { } ''
> +    mkdir -p $out
> +    ${lib.concatMapStringsSep "\n" (d: "ln -s ${d} $out/${d.dictFileName}") dictionaries}
> +  '';

Would symlinkJoin or linkfarm work here instead?
