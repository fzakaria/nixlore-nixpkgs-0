From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sipsimple: init at 5.3.3.2
Date: Sun, 27 Jul 2025 18:25:36 +0000
Message-ID: <428896.rc2234087947@nixpkgs.nixlore.dev>
In-Reply-To: <428896.patch.bc5fb869bb6d@nixpkgs.nixlore.dev>
References: <428896@nixpkgs.nixlore.dev> <428896.patch.bc5fb869bb6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428896#discussion_r2234087947
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  extDeps = {
> +    pjsip = rec {
> +      # Hardcoded in get_dependencies.sh, checked at buildtime
> +      version = "2.10";
> +      src = fetchurl {
> +        url = "https://github.com/pjsip/pjproject/archive/${version}.tar.gz";
> +        hash = "sha256-k2pMW5hgG1IyVGOjl93xGrQQbGp7BPjcfN03fvu1l94=";
> +      };

```suggestion
      src = fetchFromGithub {
        owner = "pjsip";
        repo = "pjproject";
        tag = version;
        hash = "";
      };
```
