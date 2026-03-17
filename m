From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncthing: fix ignorePatterns error
Date: Tue, 17 Mar 2026 11:05:29 +0000
Message-ID: <496885.rc2945999723@nixpkgs.nixlore.dev>
In-Reply-To: <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
References: <496885@nixpkgs.nixlore.dev> <496885.patch.62e64cd2b669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496885#discussion_r2945999723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/many-devices.nix b/nixos/tests/syncthing/many-devices.nix
> @@ -67,14 +67,18 @@ let
> [...]
>            "${pkgs.libxml2}/bin/xmllint "
> -          "--xpath 'string(//${t}[@id=\"${id}\"]/@id)' ${configPath}"
> +          "--xpath 'string(//${ts}[@id=\"${id}\"]/@id)' ${configPath}"
>        )
> -      print("${t}.id = {}".format(configVal_${t}))
> -      assert "${id}" ${if not then "not" else ""} in configVal_${t}
> +      print("${ts}.id = {}".format(configVal_${ts}))
> +      assert "${id}" ${if not then "not" else ""} in configVal_${ts}

Hmm it took me a few minutes to understand this design, and I'm not sure I like it. To be more specific, I don't like how the `t` argument is checked for a `folder` substring in it (also assymetrically to `device` substring not being checked). `t` is type and should be either `folder` or `device`, period. I'd prefer if:

Whenever `checkSettingsToDelete` is used, manually call `checkSettingsWithId` directly with `t = "folder"` and the proper id. Or, probably more correctly, the `IDsToDelete` attribute set should be modified to become a list like this (with `checkSettingsToDelete` function changing accordingly):

```nix
[
  {
    t = "folder";
    id = "...";
  }
  {
    t = "device";
    id = "...";
  }
]
```
