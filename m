From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/vm: fix fillDiskWith*
Date: Sat, 25 Apr 2026 10:09:40 +0000
Message-ID: <513033.rc3141802758@nixpkgs.nixlore.dev>
In-Reply-To: <513033.rc3141782757@nixpkgs.nixlore.dev>
References: <513033@nixpkgs.nixlore.dev> <513033.rc3141782757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513033#discussion_r3141802758
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -730,7 +730,8 @@ let
>              memSize
>              ;
>  
> -          debs = (lib.intersperse "|" debs);
> +          debsFlat = lib.flatten debs;
> +          debsGrouped = debs;

You are missing something: `debClosureGenerator` writes a `.nix` file that does indeed contain nested lists, which encode groupings that are (apparently) necessary to avoid dependency problems in the install part of `fillDiskWithDebs` - but not necessary for the unpack part (which makes sense since it's just writing files to disk). 

So we can and should flatten the structure so it is iterated over correctly: otherwise we have situations where a single `deb` in the loop is actually something like `'deb1 deb2'` and `dpkg-deb --extract` doesn't like that.

When installing each nested list possibly consisting of multiple packages is processed by a single `dpkg --install` so we keep the nested structure for that purpose.
