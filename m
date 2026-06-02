From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multi-scrobbler: init at 0.15.0
Date: Tue, 02 Jun 2026 18:42:24 +0000
Message-ID: <519119.rc3343609889@nixpkgs.nixlore.dev>
In-Reply-To: <519119.rc3343533546@nixpkgs.nixlore.dev>
References: <519119@nixpkgs.nixlore.dev> <519119.rc3343533546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519119#discussion_r3343609889
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/multi-scrobbler/package.nix b/pkgs/by-name/mu/multi-scrobbler/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-0YvtfzfuHBK6bhPQNLC44b6UpumRwkjmZj0B94dbqvM=";
> +  };
> +
> +  # Upstream lockfile is missing resolved URLs for most packages
> +  # (https://github.com/npm/cli/issues/6301)
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

I assumed that it was an issue with the tooling which makes it rather feindish because when more deps are added must we re-do this fix? Must they remember to use a workflow that isn't their default? Ideas welcome.
