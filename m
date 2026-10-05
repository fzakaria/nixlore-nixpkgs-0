From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Mon, 05 Oct 2026 15:52:48 +0000
Message-ID: <566013.rc4185978846@nixpkgs.nixlore.dev>
In-Reply-To: <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev> <566013.patch.e57f7f9d829e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#discussion_r4185978846
X-GitHub-Login: lennartmueh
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

```suggestion
    Nix stores contain a large amount of small files which may exhaust the
    filesystem's default inode allocation. This recommended reduced ratio
    comes at the cost of having 1.6% less available space.
```
