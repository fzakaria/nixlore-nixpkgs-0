From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: fix evaluation when entries is empty
Date: Sun, 15 Feb 2026 19:21:00 +0000
Message-ID: <490790.rc2809852726@nixpkgs.nixlore.dev>
In-Reply-To: <490790.patch.0fb0ae355282@nixpkgs.nixlore.dev>
References: <490790@nixpkgs.nixlore.dev> <490790.patch.0fb0ae355282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490790#discussion_r2809852726
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -687,7 +687,7 @@ rec {
>          # This is the best we can do since the other attrs are either defined here, or curried values that
>          # we cannot extract a position from
>          pos =
> -          if lib.isAttrs entries then
> +          if (lib.isAttrs entries) && (entries != { }) then

The parens aren't needed,


```suggestion
          if lib.isAttrs entries && entries != { } then
```


but I'll assume they're a stylistic choice
