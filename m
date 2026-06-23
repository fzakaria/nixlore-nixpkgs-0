From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reapply "pkgs-lib/formats: Use .attrs.json where possible"
Date: Tue, 23 Jun 2026 17:19:06 +0000
Message-ID: <534609.rc3461616266@nixpkgs.nixlore.dev>
In-Reply-To: <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
References: <534609@nixpkgs.nixlore.dev> <534609.patch.efdeeebcb912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534609#discussion_r3461616266
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats/configobj/generate.py b/pkgs/pkgs-lib/formats/configobj/generate.py
> @@ -1,7 +1,8 @@
>  import json
> +import os
>  import sys
>  from configobj import ConfigObj
>  
>  config = ConfigObj(interpolation=False, encoding="UTF8")
> -config.update(json.load(sys.stdin))
> +config.update(json.load(open(os.environ["NIX_ATTRS_JSON_FILE"])).get("valuesJSON"))

Nit this would be more readable when broken up a little, e.g.:
```suggestion
attrs = json.load(open(os.environ["NIX_ATTRS_JSON_FILE"]))
config.update(attrs.get("valuesJSON"))
```

or even more explicitly:
```suggestion
with open(os.environ["NIX_ATTRS_JSON_FILE"]) as f:
    attrs = json.load(f)
config.update(attrs.get("valuesJSON"))
```

(`attrs.get("value")` after my other feedback)
