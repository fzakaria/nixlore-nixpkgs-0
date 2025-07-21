From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pylucidio: init at 2.4.0
Date: Mon, 21 Jul 2025 01:55:03 +0000
Message-ID: <426961.rc2218065736@nixpkgs.nixlore.dev>
In-Reply-To: <426961.patch.731f2eac81f1@nixpkgs.nixlore.dev>
References: <426961@nixpkgs.nixlore.dev> <426961.patch.731f2eac81f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426961#discussion_r2218065736
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylucidio/default.nix b/pkgs/development/python-modules/pylucidio/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  unpackPhase = ''
> +    runHook preUnpack
> +
> +    tar xf $src/pylucidio-${version}*.tar.gz
> +    sourceRoot=$(echo pylucidio-${version}*)
> +
> +    runHook postUnpack
> +  '';

```suggestion
  postUnpack = ''
    tar xf $src/pylucidio-${version}*.tar.gz
  '';
  
  sourceRoot = "${src.name}/${src.name}";
```
