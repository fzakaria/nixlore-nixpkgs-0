From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-language-server: init at 0.9.0
Date: Tue, 30 Jun 2026 17:16:56 +0000
Message-ID: <523679.rc3500606529@nixpkgs.nixlore.dev>
In-Reply-To: <523679.rc3448494114@nixpkgs.nixlore.dev>
References: <523679@nixpkgs.nixlore.dev> <523679.rc3448494114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523679#discussion_r3500606529
X-GitHub-Login: SigmaSquadron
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

It would, which is why we don't interpolate `pname`.
