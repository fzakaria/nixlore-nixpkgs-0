From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wheelwizard: init at 2.3.3
Date: Wed, 22 Oct 2025 22:10:03 +0000
Message-ID: <451649.rc2453462669@nixpkgs.nixlore.dev>
In-Reply-To: <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
References: <451649@nixpkgs.nixlore.dev> <451649.patch.fedf6ea39740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451649#discussion_r2453462669
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wh/wheelwizard/package.nix b/pkgs/by-name/wh/wheelwizard/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +    mkdir -p $out/bin
> +
> +    cp -r WheelWizard/bin/Release/net8.0/* $out/lib/${pname}/
> +
> +
> +    makeWrapper $out/lib/${pname}/WheelWizard $out/bin/WheelWizard \
> +      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime ]}

```suggestion
    mkdir -p $out/bin $out/lib/wheelwizard

    cp -r WheelWizard/bin/Release/net8.0/* $out/lib/wheelwizard/

    makeWrapper $out/lib/wheelwizard/WheelWizard $out/bin/WheelWizard \
      --prefix PATH : ${lib.makeBinPath [ dotnet-runtime ]}
```
using pname like this is an anti pattern
