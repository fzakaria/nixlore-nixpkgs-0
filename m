From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cryptpad: 2025.6.0 -> 2025.9.0
Date: Tue, 11 Nov 2025 10:12:12 +0000
Message-ID: <460298.rc2513626601@nixpkgs.nixlore.dev>
In-Reply-To: <460298.rc2513080686@nixpkgs.nixlore.dev>
References: <460298@nixpkgs.nixlore.dev> <460298.rc2513080686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460298#discussion_r2513626601
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -11,10 +11,16 @@
> [...]
>    rdfind,
>    unzip,
> +  # Cryptpad supports multiple versions of onlyoffice
> +  # The first version supported in nixpkgs came with v7 installed so no docment have been
> +  # created with an older version and we don't need anything earlier
> +  # The old versions are only needed until all files have been opened with a newer version
> +  # available
> +  oldest_needed_version ? "v7",

I think we can keep them for now until we verify that migration does work on NixOS, but I think it would be better to mention this in the comment.
