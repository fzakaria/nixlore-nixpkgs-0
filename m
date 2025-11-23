From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Sun, 23 Nov 2025 03:23:36 +0000
Message-ID: <462064.rc2553730167@nixpkgs.nixlore.dev>
In-Reply-To: <462064.patch.75830833efea@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.patch.75830833efea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2553730167
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    install -Dm755 kreya -t $out/lib
> +    install -Dm755 *.so -t $out/lib
> +
> +    cp -r example-project $out/lib
> +    cp -r protoc $out/lib
> +    cp kreya.xml $out/lib
> +
> +    makeWrapper $out/lib/kreya $out/bin/kreya \

```suggestion
    makeProgram $out/bin/kreya \
```
Also do we need to add all those libraries to LD_LIBRARY_PATH? We want to keep that to an absolute minimum and rely on autoPatchelfHook for most things
