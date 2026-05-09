From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchsvn: add tag parameter support
Date: Sat, 09 May 2026 14:57:22 +0000
Message-ID: <489173.rc3213307947@nixpkgs.nixlore.dev>
In-Reply-To: <489173.rc2798879280@nixpkgs.nixlore.dev>
References: <489173@nixpkgs.nixlore.dev> <489173.rc2798879280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489173#discussion_r3213307947
X-GitHub-Login: qweered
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

Implemented
