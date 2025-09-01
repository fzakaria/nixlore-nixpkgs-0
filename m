From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/deprecate freeform type bad type
Date: Mon, 01 Sep 2025 14:57:00 +0000
Message-ID: <439189.rc2314174159@nixpkgs.nixlore.dev>
In-Reply-To: <439189.patch.c58629cb7ee6@nixpkgs.nixlore.dev>
References: <439189@nixpkgs.nixlore.dev> <439189.patch.c58629cb7ee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439189#discussion_r2314174159
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1449,11 +1449,22 @@ let
> [...]
>                        };
> -                      value = abort "(t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type.";
> +                      value =
> +                        if lib.oldestSupportedReleaseIsAtLeast 2511 then
> +                          abort "while accessing option ${showOption loc}: (t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type."
> +                        else
> +                          lib.warn
> +                            "deprecation warning: while accessing option ${showOption loc}: (t.merge.v2 defs).value must only be accessed when `.headError == null`. This is a bug in code that consumes a module system type."

```suggestion
                            "deprecation warning: while accessing option ${showOption loc}: (t.merge.v2 defs).value must only be accessed when `.headError == null`. This means the type is incorrect and will throw an error on the next release."
```

Or something like this. "a bug in code that consumes a module system type" isn't really actionable.
As a user i would like to know that i need to fix my type. This gives the impression that there is nothing to be done from a users side.
