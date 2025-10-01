From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Wed, 01 Oct 2025 11:59:10 +0000
Message-ID: <447265.rc2394325748@nixpkgs.nixlore.dev>
In-Reply-To: <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2394325748
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-bin/package.nix b/pkgs/by-name/cl/claude-code-bin/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +  ++ lib.optionals (!stdenvNoCC.isDarwin) [ autoPatchelfHook ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    installBin $src
> +    wrapProgram $out/bin/claude \
> +      --set DISABLE_AUTOUPDATER 1

What's the community's opinion on disabling telemetry in nixpkgs?

```suggestion
    wrapProgram $out/bin/claude \
      --set DISABLE_AUTOUPDATER 1 \
      --set DISABLE_TELEMETRY 1 \
      --set DISABLE_ERROR_REPORTING 1
```

https://discourse.nixos.org/t/should-commercial-actors-ship-telemetry-in-nixpkgs/60279/6
