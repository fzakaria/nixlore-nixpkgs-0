From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types: introduce a `fileset` type
Date: Mon, 28 Jul 2025 14:50:32 +0000
Message-ID: <428293.rc2236811878@nixpkgs.nixlore.dev>
In-Reply-To: <428293.rc2231443404@nixpkgs.nixlore.dev>
References: <428293@nixpkgs.nixlore.dev> <428293.rc2231443404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428293#discussion_r2236811878
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -605,6 +609,13 @@ let
> [...]
>        };
>  
> +      fileset = mkOptionType {
> +        name = "fileset";
> +        description = "fileset";
> +        check = isFileset;
> +        merge = loc: defs: unions (map (x: x.value) defs);
> +      };

I have added module tests in d4d4c54bb018014ba4b8d0864537a31202eeb638. The bug you fixed here would be caught by `ok5`. I'll let you close the conversation if you are satisfied. I am happy to add more stuff if you think that is useful or necessary!
