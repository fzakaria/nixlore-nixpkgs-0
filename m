From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sat, 27 Sep 2025 23:58:36 +0000
Message-ID: <446211.rc2384393576@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384323287@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384323287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2384393576
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    turingplus
> +  ];
> +
> +  postPatch = ''
> +    # Replace hardcoded /bin/rm in various files
> +    find . -type f -exec sed -i 's#/bin/rm#rm#g' {} +

For this one maybe it's just better to generate a patch file and apply it with `patches = [ ./whatever.patch ]` instead?

But there are also cases in which hardcoded paths (such as `/usr/local/lib/tplus`) need to be replaced with a Nix store location, which has to be done dynamically. So if `substituteInPlace` should be used for those replacements, the only option I can think of would be to create a list of files like the one above.
