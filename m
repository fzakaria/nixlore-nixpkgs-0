From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {bitmap,editres,fonttosfnt,iceauth,oclock,setxkbmap}: refactor & move to pkgs/by-name from xorg namespace
Date: Sun, 23 Nov 2025 11:42:36 +0000
Message-ID: <464137.rc2554009593@nixpkgs.nixlore.dev>
In-Reply-To: <464137.patch.fbb37636a686@nixpkgs.nixlore.dev>
References: <464137@nixpkgs.nixlore.dev> <464137.patch.fbb37636a686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464137#discussion_r2554009593
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitmap/package.nix b/pkgs/by-name/bi/bitmap/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "bitmap";
> +  version = "1.1.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "xorg";
> +    repo = "app/bitmap";

We have group for cases like this:

```suggestion
    group = "xorg";
    owner = "app";
    repo = "bitmap";
```
