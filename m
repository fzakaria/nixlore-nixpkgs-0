From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsvn: add tag parameter support
Date: Thu, 12 Feb 2026 13:23:36 +0000
Message-ID: <489173.rc2798879280@nixpkgs.nixlore.dev>
In-Reply-To: <489173.patch.111b20482aad@nixpkgs.nixlore.dev>
References: <489173@nixpkgs.nixlore.dev> <489173.patch.111b20482aad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489173#discussion_r2798879280
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
> @@ -22,35 +22,62 @@ let
> [...]
> +          head pathParts;
>      in
>      "${repoName}-r${toString rev}";
> +
> +  # Constructs the final URL from base url, path, and tag.
> +  # - If `tag` is set, appends `/tags/${tag}` to the URL
> +  # - Otherwise, appends `/${path}` if path is not empty
> +  getFullUrl =

Why make this a function you call twice when you can just have `let fullURL = …` (you miss-cased the name as URL is an initialism & Nix tends to respect casing, `fromJSON`, `importJSON`, `fromTOML`, `toXML`, `nameFromURL`, & so on), that falls thru this branching logic instead of needing to call + have default parameters.
