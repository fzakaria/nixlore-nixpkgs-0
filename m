From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] _0wm-{client,server}: init
Date: Mon, 30 Nov 2026 15:44:19 +0000
Message-ID: <592528.rc4741571563@nixpkgs.nixlore.dev>
In-Reply-To: <592528.rc4740257685@nixpkgs.nixlore.dev>
References: <592528@nixpkgs.nixlore.dev> <592528.rc4740257685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592528#discussion_r4741571563
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_0/_0wm-client/package.nix b/pkgs/by-name/_0/_0wm-client/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    ''}
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${lib.getExe serve} $out/bin/0wm-client \
> +      --prefix PATH : ${lib.makeBinPath [ xsel ]} \

> Would be nice to know why this is needed.

```
❯ ./result/bin/0wm-client
 UPDATE  The latest version of `serve` is 14.2.8
 ERROR  Cannot copy server address to clipboard: Couldn't find the `xsel` binary and fallback didn't work. On Debian/Ubuntu you can install xsel with: sudo apt installxsel.
```

We're already using this for [some of our packages](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+%22lib.makeBinPath+%5B+xsel+%5D%22&type=code).

> If this is needed then what about for wayland users?

This works in my system under Gnome 50 (Wayland), most probably under XWayland. Dunno if `serve` supports other tools for copying to clipboard, but it's only mentioning xsel.
