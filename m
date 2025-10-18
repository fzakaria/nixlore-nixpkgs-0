From: "rafaelrc7" <rafaelrc7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdrpp: fix darwin build & server mode, add options, simplify
Date: Sat, 18 Oct 2025 00:21:34 +0000
Message-ID: <452963.rc2441474156@nixpkgs.nixlore.dev>
In-Reply-To: <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
References: <452963@nixpkgs.nixlore.dev> <452963.patch.fc62fcb838e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452963#discussion_r2441474156
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdrpp/package.nix b/pkgs/by-name/sd/sdrpp/package.nix
> @@ -15,82 +15,88 @@
> [...]
>  
>    # SDR++ uses a rolling release model.
>    # Choose a git hash from head and use the date from that commit as
>    # version qualifier
> -  git_hash = "27ab5bf3c194169ddf60ca312723fce96149cc8e";
> -  git_date = "2024-01-22";
> -  version = "1.1.0-unstable-" + git_date;
> +  version = "unstable-2025-10-06";

I believe this should be `1.2.1-unstable-2025-10-06`, according to [pkgs/README.md#Versioning](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#Versioning) "It must start with a digit.", and my proposed change is the standard.

Furthermore, the selected commit is from October 5th I believe, and there is a more recent one from October 9th (why not use this one)?

```suggestion
  version = "1.2.1-unstable-2025-10-05";
```
