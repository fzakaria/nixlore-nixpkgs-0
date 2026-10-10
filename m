From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sat, 10 Oct 2026 00:32:57 +0000
Message-ID: <549682.rc4235638278@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4233994024@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4233994024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4235638278
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +      --set APP_VERSION ${finalAttrs.env.APP_VERSION} \
> +      --set APP_REVISION ${finalAttrs.env.APP_REVISION} \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +      --add-flags "-Djava.library.path=${lib.makeLibraryPath finalAttrs.buildInputs}" \
> +      --add-flags "--enable-native-access=ALL-UNNAMED --enable-preview -jar $out/share/grimmory/grimmory.jar"
> +  '';
> +
> +  passthru.grimmory-frontend = grimmory-frontend;

Yep, agreed. This is a bit of a legacy from before I got the frontend embedding properly and was instead serving it via Caddy/Nginx.
