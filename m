From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 15:04:21 +0000
Message-ID: <534609.rc3460768032@nixpkgs.nixlore.dev>
In-Reply-To: <534609.rc3460753455@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.rc3460753455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3460768032
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1033,23 +1027,21 @@ optionalAttrs allowAliases aliases
> [...]
>                    import json
>                    import os
>                    import xmltodict
>  
> -                  with open(os.environ["valuePath"], "r") as f:
> -                      print(xmltodict.unparse(json.load(f), full_document=${
> +                  with open(os.environ["NIX_ATTRS_JSON_FILE"], "r") as f:
> +                      print(xmltodict.unparse(json.load(f)["value"], full_document=${

Or maybe this format's type already restricts `value = null`? If so, we need a `shouldFail` test.

Currently, I only see one test for `formats.xml`: https://github.com/NixOS/nixpkgs/blob/65edbb07a407e80281e3b983c2497f3754a21580/pkgs/pkgs-lib/tests/formats.nix#L1173-L1199
