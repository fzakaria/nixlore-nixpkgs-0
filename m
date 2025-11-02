From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/request-reviews: untangle owner-related bash code
Date: Sun, 02 Nov 2025 00:20:27 +0000
Message-ID: <457503.rc2484020898@nixpkgs.nixlore.dev>
In-Reply-To: <457503.patch.3bef0dcf6588@nixpkgs.nixlore.dev>
References: <457503@nixpkgs.nixlore.dev> <457503.patch.3bef0dcf6588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457503#discussion_r2484020898
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/request-reviews/default.nix b/ci/request-reviews/default.nix
> @@ -3,20 +3,15 @@
> [...]
>    src = lib.fileset.toSource {
>      root = ./.;
>      fileset = lib.fileset.unions [
> -      ./get-code-owners.sh
>        ./request-reviewers.sh
> -      ./request-code-owner-reviews.sh
>      ];
>    };

In `workflows/reviewers: request owners and maintainers at once `:

Can we now simplify this to just `src = ./request-reviewers.sh`? That'd probably require refactoring how we unpack `src`...

At the very least, we can drop the `unions`, without any other refactors:

```nix
src = lib.fileset.toSource {
  root = ./.;
  fileset = ./request-reviews.sh;
}
```
