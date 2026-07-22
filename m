From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kobweb-cli: init at 0.9.21
Date: Wed, 22 Jul 2026 10:51:29 +0000
Message-ID: <452229.rc3629605607@nixpkgs.nixlore.dev>
In-Reply-To: <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
References: <452229@nixpkgs.nixlore.dev> <452229.patch.e0ebe6d83295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452229#discussion_r3629605607
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kobweb-cli/package.nix b/pkgs/by-name/ko/kobweb-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/bin
> +    mkdir -p $out/lib
> +    cp -r kobweb/build/scriptsShadow/* $out/bin
> +    cp -r kobweb/build/libs/* $out/lib
> +    chmod +x $out/bin/kobweb
> +    wrapProgram $out/bin/kobweb \
> +      --prefix PATH : ${jdk11}/bin
> +  '';

```suggestion
    runHook postInstall
  '';
```
