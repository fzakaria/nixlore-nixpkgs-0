From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:25:56 +0000
Message-ID: <478575.rc2678918914@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678635332@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678635332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678918914
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -6,82 +6,63 @@
> [...]
> +      "product"
> +      "productShort"
> +      "wmClass"
> +      "libdbm"
> +      "fsnotifier"
> +      "extraLdPath"
> +      "extraWrapperArgs"
> +    ];

Regading your quote: I think which order we do this in kinda makes no difference, since we'll end up with the Darwin builder getting most of these attrs, even though it doesn't use them, regardless, unless we would specify separate drvs for Linux and Darwin for all IDEs, which doesn't make any sense really.

I'll think about this a bit, because I also kinda don't like that there isn't one place that documents the arguments. I guess having the `excludeDrvArgNames` here in this file at least allows seeing all of them in one file and we could even add documentation comments for them here as well.

I couldn't really find any example of how this is solved elsewhere, the pattern of needing to have a completely different base drv for Darwin and Linux seems to be somewhat unique.

We could maybe put all the Linux-specific attributes into a sub-attrset `linux` but this seems very confusing and may cause issues in the future, if we need some of them for the Darwin builder as well.
