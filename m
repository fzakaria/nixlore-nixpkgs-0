From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.options: several small performance cleanups
Date: Sun, 10 May 2026 12:43:01 +0000
Message-ID: <517802.rc3214861203@nixpkgs.nixlore.dev>
In-Reply-To: <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
References: <517802@nixpkgs.nixlore.dev> <517802.patch.e037573b25d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517802#discussion_r3214861203
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -498,26 +508,33 @@ rec {
> [...]
> +              showDefs [
> +                first
> +                def
> +              ]
> +            }\n${prioritySuggestion}"
> +          else
> +            first
> +        ) (head defs) (tail defs)).value;

I guess we could even do:

`foldl' (...) (head defs) defs;`

This would simply trade to compare the first def with itself (always eq) and avoid the expensive call to `tail` entirely. This is less correct but should be equivalent and more performant on large def lists? 

Though i think the distribution is heavily tilted towards small defs lists. Probably worth a try?
