From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lixPackageSets.lix_2_9{1,2}: drop
Date: Fri, 18 Jul 2025 06:26:27 +0000
Message-ID: <426260.rc2215085278@nixpkgs.nixlore.dev>
In-Reply-To: <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
References: <426260@nixpkgs.nixlore.dev> <426260.patch.db848140ebc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426260#discussion_r2215085278
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
> @@ -262,10 +194,7 @@ lib.makeExtensible (self: {
>    };
>  
>    latest = self.lix_2_93;
> -
> -  # Note: This is not yet 2.92 because of a non-deterministic `curl` error.
> -  # See: https://git.lix.systems/lix-project/lix/issues/662
> -  stable = self.lix_2_91;
> +  stable = self.lix_2_92;

I don't think this is a good idea. 2.92 contains a known deadlock during substitution and I don't think there is any reason at all to use it over 2.93.
