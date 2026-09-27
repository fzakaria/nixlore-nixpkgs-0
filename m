From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: enable rust support
Date: Sun, 27 Sep 2026 14:21:06 +0000
Message-ID: <567405.rc4115680411@nixpkgs.nixlore.dev>
In-Reply-To: <567405.patch.6e9e4313d59b@nixpkgs.nixlore.dev>
References: <567405@nixpkgs.nixlore.dev> <567405.patch.6e9e4313d59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567405#discussion_r4115680411
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1077,8 +1077,8 @@ with pkgs;
>      osxkeychainSupport = false;
>      pythonSupport = false;
>      perlSupport = false;
> -    rustSupport = false; # Needed for bootstrap
>      withpcre2 = false;
> +    cargo = cargo.override { auditable = false; }; # Break `cargo-auditable` -> `fetch-cargo-vendor` -> `nix-prefetch-git` -> `gitMinimal` cycle

Nice! Much simpler than my nonsense! I'll kick off some tests now.
