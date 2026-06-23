From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 15:01:50 +0000
Message-ID: <534609.rc3460753455@nixpkgs.nixlore.dev>
In-Reply-To: <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3460753455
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

Should this be:
```suggestion
                      print(xmltodict.unparse(json.load(f).get("value"), full_document=${
```
or maybe (for readability):
```suggestion
                      value = json.load(f).get("value")
                      print(xmltodict.unparse(value, full_document=${
```
Otherwise `["value"]` will produce a `KeyError` if missing:
```py
>>> json.loads("{}")["value"]
Traceback (most recent call last):
  File "<python-input-5>", line 1, in <module>
    json.loads("{}")["value"]
    ~~~~~~~~~~~~~~~~^^^^^^^^^
KeyError: 'value'

>>> json.loads("{}").get("value")

>>> json.loads("{}").get("value") is None
True
```
