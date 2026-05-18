From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jspecify: build fromSource with gradle
Date: Mon, 18 May 2026 00:08:42 +0000
Message-ID: <521149.rc3255714043@nixpkgs.nixlore.dev>
In-Reply-To: <521149.patch.4d07bd6b4660@nixpkgs.nixlore.dev>
References: <521149@nixpkgs.nixlore.dev> <521149.patch.4d07bd6b4660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521149#discussion_r3255714043
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jspecify/package.nix b/pkgs/by-name/js/jspecify/package.nix
> @@ -1,34 +1,63 @@
> [...]
> -    install -Dm444 ${finalAttrs.src.jar} $out/share/java/${finalAttrs.pname}-${finalAttrs.version}.jar
> +    install -Dm644 build/libs/jspecify-${finalAttrs.version}.jar \
> +      $out/share/java/jspecify-${finalAttrs.version}.jar
>  
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = writeShellScript "update-jspecify" ''

I think this would be cleaner with `_experimental-update-script-combinators.sequence` and `nix-update-script`. See https://github.com/NixOS/nixpkgs/pull/513463 for an example of that pattern.
