From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:35:45 +0000
Message-ID: <438016.rc2308487471@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308487471
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kb-python/package.nix b/pkgs/by-name/kb/kb-python/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    owner = "pachterlab";
> +    rev = "v${version}";
> +    hash = "sha256-py4g8iAJZ6Z6fPP/QeCXnDV9U9d8CH8JY/+oXha18tI=";
> +  };
> +
> +  postPatch = ''
> +    sed -i -e 's,^KALLISTO_PATH =.*,KALLISTO_PATH = "${lib.getBin kallisto}/bin/kallisto",' kb_python/config.py
> +    sed -i -e 's,^BUSTOOLS_PATH =.*,BUSTOOLS_PATH = "${lib.getBin bustools}/bin/bustools",' kb_python/config.py

```suggestion
    substituteInPlace kb_python/config.py \
      --replace-fail "BUSTOOLS_PATH =" "BUSTOOLS_PATH = ${lib.getExe bustools} #" \
      --replace-fail "KALLISTO_PATH =" "KALLISTO_PATH = ${lib.getExe kallisto} #"
```
