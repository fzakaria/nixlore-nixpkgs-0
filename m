From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Fri, 09 Oct 2026 23:12:08 +0000
Message-ID: <566013.rc4235304641@nixpkgs.nixlore.dev>
In-Reply-To: <566013.rc4185978846@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.rc4185978846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4235304641
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -287,22 +287,30 @@ Once complete, you can follow with
> [...]
> +    This creates an ext4 partition at `/dev/sda1`, adds the label "nixos"
> +    and `-i` configures our recommended bytes-per-inode ratio. Leave out
> +    `-i 8192` if your disk does not hold the Nix store.
> +
> +    ::: {.note}
> +    A Nix store contains a huge amount of small files which can exhaust the
> +    filesystems default inode allocation quickly. Our recommended ratio comes
> +    at the cost of having roughly 1.6% less available space.

https://github.com/user-attachments/assets/54a35697-cc14-4b24-884c-082c7173d472

I landed here for the moment. I kinda don't like that it's now three lines long but i currently don't have a better sentences and i also kinda would like to bring this PR over the finish line at some point :see_no_evil:
