From: "CommandMC" <CommandMC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Mon, 11 Aug 2025 11:09:49 +0000
Message-ID: <432183.rc2266370149@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2265334316@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2265334316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2266370149
X-GitHub-Login: CommandMC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
> @@ -15,6 +15,8 @@
>    legendary-heroic,
>    nile,
>    comet-gog,
> +  galaxy-dummy-service,
> +  heroic-epic-integration,

Ideally the versions of all helper binaries would be pinned here (I'm not a NixOS user, so I'm not aware of how you guys handle past package versions). If we want to update one of the helper binaries used in Heroic, we
1. publish a new release in the relevant repo
2. adjust a script in Heroic's repository to download the binaries from the new release
3. ship a new Heroic version, whenever that's ready, with the new binaries, while the old already-released version continues to use the versions it came with

Basically every release of our helper binaries contains breaking changes, or at least isn't tested for functionality with the last release of Heroic (because that's not what it's intended for). Meaning not pinning the version here might cause issues in the future
To give you an example, I'm currently working on more intuitive cloud save support, which requires changes for Legendary and gogdl. If a version with those changes is used by the latest release of Heroic, save sync will not function at all

It's fine by me if this doesn't happen *in this PR*, but I'd certainly recommend implementing this at some point
