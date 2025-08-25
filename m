From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nmgui: init at 1.0.0
Date: Mon, 25 Aug 2025 09:07:18 +0000
Message-ID: <436160.rc2297539743@nixpkgs.nixlore.dev>
In-Reply-To: <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
References: <436160@nixpkgs.nixlore.dev> <436160.patch.b65a6037444f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436160#discussion_r2297539743
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nm/nmgui/package.nix b/pkgs/by-name/nm/nmgui/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +    # Copy the app files
> +    cp -r app $out/opt/nmgui/
> +
> +    runHook postInstall
> +  '';
> +
> +  postFixup = ''
> +    makeWrapper ${python3Packages.python.interpreter}/bin/python3 $out/bin/nmgui \

This is wrong. It doesn't even build... Please do test your things, saves everyone time.

```suggestion
    makeWrapper ${python3Packages.python.interpreter} $out/bin/nmgui \
```
