From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Sun, 28 Sep 2025 09:09:01 +0000
Message-ID: <446211.rc2385143029@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2384323287@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2384323287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2385143029
X-GitHub-Login: trofi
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

I would say that `substituteInPlace` call looks reasonable. But any other way looks fine as well.
