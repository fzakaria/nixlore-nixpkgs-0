From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Fri, 09 Oct 2026 19:52:43 +0000
Message-ID: <549682.rc4234007571@nixpkgs.nixlore.dev>
In-Reply-To: <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.patch.26e7d0961ce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4234007571
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +      --add-flags "--enable-native-access=ALL-UNNAMED --enable-preview -jar $out/share/grimmory/grimmory.jar"
> +  '';
> +
> +  passthru.grimmory-frontend = grimmory-frontend;
> +
> +  passthru.updateScript = writeShellScript "update-grimmory" ''
> +    ${lib.getExe nix-update} grimmory --src-only
> +    ${lib.getExe nix-update} --subpackage grimmory-frontend grimmory --no-src

```suggestion
    ${lib.getExe nix-update} --subpackage grimmory-frontend grimmory
```

A single call should handle the src and both packages.
