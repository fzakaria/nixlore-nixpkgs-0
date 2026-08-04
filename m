From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] formats: use AST-based approach for codegen
Date: Tue, 04 Aug 2026 11:54:58 +0000
Message-ID: <549114.rc3712126445@nixpkgs.nixlore.dev>
In-Reply-To: <549114.patch.18bcb2238b53@nixpkgs.nixlore.dev>
References: <549114@nixpkgs.nixlore.dev> <549114.patch.18bcb2238b53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549114#discussion_r3712126445
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -967,36 +967,44 @@ optionalAttrs allowAliases aliases
> [...]
>                      elif type(value) is dict:
> -                        return '\n'.join([
> -                            "{",
> -                            *[f"'{k.replace('\''', '\\\''')}': {recursive_repr(v)}," for k, v in value.items()],
> -                            "}",
> -                        ])
> +                        if value.get("_type") == "raw":
> +                            return ast.parse(value["value"], mode="eval").body

I believe this will also have the side-effect of stripping comments, so the documentation should maybe note that. _(If https://github.com/PyCQA/redbaron was maintained we could use that grumble grumble, but currently it fails with various unpacking expressions and predates the addition of match case statements.)_

Also, IIRC the python ast has a distinction between statements and expressions, have you tested a list of raw values?
