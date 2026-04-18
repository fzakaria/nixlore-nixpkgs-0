From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] types.attrList: init
Date: Sat, 18 Apr 2026 18:18:15 +0000
Message-ID: <510698.rc3105616373@nixpkgs.nixlore.dev>
In-Reply-To: <510698.rc3105535788@nixpkgs.nixlore.dev>
References: <510698@nixpkgs.nixlore.dev> <510698.rc3105535788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510698#discussion_r3105616373
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -494,6 +494,23 @@ Composed types are types that take a type as parameter. `listOf
> 
>        Displays the option as `foo.<id>` in the manual.
> 
> +`types.attrList` *`t`*
> +
> +:   An ordered list of single-attribute attribute sets, where each value is of *`t`* type.
> +    The output is always `[ { name1 = value1; } { name2 = value2; } ... ]`.

Yes, but truly attrset shaped would defeat the ordering. Not sure if there's a middle ground that's actually useful.
We could easily `zipAttrsWith` this into an auxiliary option.
- *main option*: definitions and output as list
- *extra option*: read-only, zipped

Alternatively, we could make the type return something like:
```nix
{
  list = [ ... ]; # as before
  attrs = {
    name1 = value1;
    name5 = [ value5_1 value5_2 ];
  };
}
```

Or for yet another alternative, we return the lossy `attrs` directly and exfiltrate the list through `valueMeta`.
