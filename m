From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/nspawn-container: init a new nspawn-container profile
Date: Mon, 22 Dec 2025 12:18:04 +0000
Message-ID: <470248.rc2639693664@nixpkgs.nixlore.dev>
In-Reply-To: <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
References: <470248@nixpkgs.nixlore.dev> <470248.patch.be846f5e47b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470248#discussion_r2639693664
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
> @@ -0,0 +1,253 @@
> [...]
> +    system.build.nspawn =
> +      let
> +        toPythonStr =
> +          s:
> +          assert builtins.typeOf s == "string";
> +          # Hack: JSON strings are (AFAIK) valid Python expressions that
> +          # represent the exact same string.
> +          builtins.toJSON s;

While this will _probably_ be fine, I wonder if it wouldn't be easier to create the same attribute-set in Nix (i.e. `{ container_name = ...; interfaces = ...; }`) and then do something like `run_nspawn.run(root_dir_str=<we need Python code here>, **json.loads(${jsonFile}))`?
