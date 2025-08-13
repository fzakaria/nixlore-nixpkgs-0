From: "Ninja3047" <Ninja3047@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: init at 0-unstable-2025-08-22
Date: Wed, 13 Aug 2025 02:04:39 +0000
Message-ID: <432035.rc2271900461@nixpkgs.nixlore.dev>
In-Reply-To: <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
References: <432035@nixpkgs.nixlore.dev> <432035.patch.4cd81eaad5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432035#discussion_r2271900461
X-GitHub-Login: Ninja3047
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cursor-cli/package.nix b/pkgs/by-name/cu/cursor-cli/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mkdir -p $out/bin $out/share/cursor-agent
> +    cp -r * $out/share/cursor-agent/
> +    ln -s $out/share/cursor-agent/cursor-agent $out/bin/cursor-agent
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = ./update.sh;

```suggestion
  passthru = {
    inherit sources;
    updateScript = ./update.sh;
  };
```
the sources variable needs to be exported in order for the update script to work
