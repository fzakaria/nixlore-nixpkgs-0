From: "Yoquec" <Yoquec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Sun, 21 Jun 2026 16:51:00 +0000
Message-ID: <523679.rc3448755129@nixpkgs.nixlore.dev>
In-Reply-To: <523679.rc3448494114@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev> <523679.rc3448494114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#discussion_r3448755129
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-language-server/package.nix b/pkgs/by-name/sm/smithy-language-server/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/{bin,share/smithy-language-server}
> +    cp -r build/install/smithy-language-server/lib $out/share/smithy-language-server/
> +
> +    makeWrapper ${lib.getExe jre} $out/bin/${finalAttrs.pname} \

Wouldn't changing this downstream break `lib.getExe` on this package? I'm going to hardcode it for now.
