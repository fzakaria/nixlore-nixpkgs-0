From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: init at 1.61.0
Date: Mon, 06 Oct 2025 18:14:45 +0000
Message-ID: <443536.rc2407799681@nixpkgs.nixlore.dev>
In-Reply-To: <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
References: <443536@nixpkgs.nixlore.dev> <443536.patch.499a50a93af7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443536#discussion_r2407799681
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +        "x86_64-linux"
> +        "aarch64-linux"
> +        "x86_64-darwin"
> +        "aarch64-darwin"
> +      ];
> +      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +      mainProgram = "smithy";
> +    };

```suggestion
    meta = {
      description = "Command-line interface for the Smithy IDL and tooling";
      homepage = "https://github.com/smithy-lang/smithy";
      license = lib.licenses.asl20;
      maintainers = with lib.maintainers; [ gotha ];
      platforms = builtins.attrNames assets;
      sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
      mainProgram = "smithy";
    };
```

`with lib;` shouldn't be used, `platforms` can also be defined via `attrNames`.
