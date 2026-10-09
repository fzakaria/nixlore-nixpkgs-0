From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Fri, 09 Oct 2026 19:51:04 +0000
Message-ID: <549682.rc4233994024@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4233994024
X-GitHub-Login: adamcstephens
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

```suggestion
  frontend = grimmory-frontend;
```

This one is a bit of a nit. The main package depends on the frontend, so no need to put it in passthru, and no need to have the attribute named grimmory-.

This is also where I'd put the actual frontend package or the callPackage as mentioned above.
