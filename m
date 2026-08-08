From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 08 Aug 2026 13:06:43 +0000
Message-ID: <540077.rc3740721062@nixpkgs.nixlore.dev>
In-Reply-To: <540077.patch.102e5f493779@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.patch.102e5f493779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3740721062
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +      --add-flags "--enable-native-access=ALL-UNNAMED --enable-preview -jar $out/share/grimmory/grimmory.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    inherit frontend;
> +    tests = nixosTests.grimmory;

More standard way of providing `passthru.tests`:


```suggestion
    tests.grimmory = nixosTests.grimmory;
```
