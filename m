From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{natto-py,openepub,subtitle-parser}: init; lute3: init at 3.10.1
Date: Tue, 28 Jul 2026 19:16:39 +0000
Message-ID: <504804.rc3668510629@nixpkgs.nixlore.dev>
In-Reply-To: <504804.rc3007299108@nixpkgs.nixlore.dev>
References: <504804@nixpkgs.nixlore.dev> <504804.rc3007299108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504804#discussion_r3668510629
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lute3/package.nix b/pkgs/by-name/lu/lute3/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +    [
> +      "--prefix"
> +      "PATH"
> +      ":"
> +      (lib.makeBinPath packagesToBinPath)
> +    ];
> +
> +  propagatedBuildInputs = lib.optionals japaneseSupport [ mecab ];

Removed. With natto-py now patched to hardcode the mecab paths itself, lute3 doesn't need mecab at all — `propagatedBuildInputs`, the `makeWrapperArgs` PATH prefix, the `japaneseSupport` flag and the `MECAB_PATH` export in `preCheck` are all gone.

Verified on the built output with a completely empty environment (`env -i`, no PATH):

```
japanese supported = True
```
