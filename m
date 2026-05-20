From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] accurse: init at 0.1.0-unstable-2025-02-16
Date: Wed, 20 May 2026 04:08:06 +0000
Message-ID: <521933.rc3271154240@nixpkgs.nixlore.dev>
In-Reply-To: <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
References: <521933@nixpkgs.nixlore.dev> <521933.patch.8943a0798fdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521933#discussion_r3271154240
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ac/accurse/package.nix b/pkgs/by-name/ac/accurse/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  makeWrapperArgs = [
> +    "--prefix PATH : ${
> +      lib.makeBinPath [
> +        librsvg
> +        xcursorgen
> +      ]
> +    }"

it takes a list for a reason
```suggestion
    "--prefix"
    "PATH"
    ":"
    (lib.makeBinPath [
        librsvg
        xcursorgen
    ])
```
```
accurse> wrapping `/nix/store/0gjgmjiz7429536xy72hx3mn8qnn89h5-accurse-0.1.0-unstable-2025-07-03/bin/accurse'...
accurse>
accurse> Builder called die: makeWrapper doesn't understand the arg --prefix PATH : /nix/store/4cvbp49wlc9d7s6rivyz2s4fg8rrz9wd-librsvg-2.61.4/bin:/nix/store/sanmnr1n4769js8wn31p050aimvrzx3w-xcursorgen-1.0.9/bin
```
