From: "aMOPel" <aMOPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] fetchDenoDeps: init
Date: Wed, 10 Dec 2025 11:26:04 +0000
Message-ID: <453904.rc2606273164@nixpkgs.nixlore.dev>
In-Reply-To: <453904.rc2604463071@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev> <453904.rc2604463071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904#discussion_r2606273164
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/deno/fetch-deno-deps/default.nix b/pkgs/build-support/deno/fetch-deno-deps/default.nix
> @@ -0,0 +1,226 @@
> [...]
> +            fetch-deno-deps-scripts
> +          ];
> +
> +          meta = {
> +            maintainers = [ lib.maintainers.aMOPel ];
> +          };
> +        }
> +        // args;

basically what I did with my appended `// args` was to invert the override direction, so that the user args override my attrset.

e.g.
```nix
{
  attr_name1,
  attr_name2,
  ...
}@args: {
  attr_name1 = "default_value1";
  attr_name2 = "default_value2";
} // args
```
This is basically equivalent to writing 
```nix
{
  attr_name1,
  attr_name2,
  ...
}@args: {
  attr_name1 = args.attr_name1 or "default_value1";
  attr_name2 = args.attr_name2 or "default_value2";
}
```
for every `attr_name`

so this was an attempt to make everything overridable by the user (see comment below)
