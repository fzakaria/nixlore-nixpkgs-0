From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protopedal: init at 2.5
Date: Mon, 11 Aug 2025 15:05:33 +0000
Message-ID: <432559.rc2267070792@nixpkgs.nixlore.dev>
In-Reply-To: <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
References: <432559@nixpkgs.nixlore.dev> <432559.patch.c70771cc5fa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432559#discussion_r2267070792
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/protopedal/package.nix b/pkgs/by-name/pr/protopedal/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  passthru.tests.help = testers.runCommand {
> +    name = "${finalAttrs.pname}-help-test";
> +    nativeBuildInputs = [ protopedal ];
> +    script = ''
> +      protopedal --help
> +      touch $out
> +    '';
> +  };

```suggestion
  passthru = {
    updateScript = nix-update-script { };
    tests.help = testers.runCommand {
      name = "${finalAttrs.finalPackage}-help-test";
      nativeBuildInputs = [ finalAttrs.finalPackage ];
      script = ''
        protopedal --help
        touch $out
      '';
    };
  };
```
