From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromRadicle: init
Date: Mon, 18 Aug 2025 07:35:47 +0000
Message-ID: <434360.rc2281543651@nixpkgs.nixlore.dev>
In-Reply-To: <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
References: <434360@nixpkgs.nixlore.dev> <434360.patch.0f4642c7961d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434360#discussion_r2281543651
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchradicle/default.nix b/pkgs/build-support/fetchradicle/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  let
> +    namespacePrefix = lib.optionalString (node != null) "refs/namespaces/${node}/";
> +    rev' = if tag != null then "refs/tags/${tag}" else rev;
> +  in
> +
> +  fetchgit (
> +    {
> +      url = "https://${seed}/${repo}.git";

Is the `.git` suffix always true?
