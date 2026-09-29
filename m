From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Tue, 29 Sep 2026 04:39:25 +0000
Message-ID: <519655.rc4129680683@nixpkgs.nixlore.dev>
In-Reply-To: <519655.rc4103131906@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev> <519655.rc4103131906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#discussion_r4129680683
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/bazarr.nix b/nixos/modules/services/misc/bazarr.nix
> @@ -6,8 +6,63 @@
> [...]
> +    (map ({ name, value }: lib.nameValuePair (envName name) (envValue name value)))
> +    lib.listToAttrs
> +  ];
> +
> +  toScript = lib.flip lib.pipe [
> +    (map ({ name, ... }: ''export ${envName name}="@str $(<$CREDENTIALS_DIRECTORY/${credId name})"''))
> +    lib.concatLines
> +  ];

Yeah, I mentioned that it only supports `@str` in the settings option description, but I could have made it clearer. That wasn't an issue when I wrote it , because bazarr only had string shaped secrets at that point, but it looks like `translator.gemini_keys` was added in `1.6.0`. So the config target moved out from under me while waiting to get it merged.

I just rewrote things so that the modules should support lists now, since it seems like something we should support going forward. It's configured like
```nix
translator.gemini_keys._secret = [ "/path/to/key0" "/path/to/key1" ]
```
and I did some type wrangling so something like
```nix
translator.gemini_keys = [ { _secret = "/path/to/key0"; } { _secret = "/path/to/key1"; } ]
```
is loudly blocked, instead of silently passing and getting screwed up.

@diogotcorreia @rhoriguchi it would be much appreciated if you two could test this out another time as well. Sorry to ask again!
