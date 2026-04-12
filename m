From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-jellyfin-exporter: init 1.4.0
Date: Sun, 12 Apr 2026 15:19:05 +0000
Message-ID: <505978.rc3069649934@nixpkgs.nixlore.dev>
In-Reply-To: <505978.rc3068847187@nixpkgs.nixlore.dev>
References: <505978@nixpkgs.nixlore.dev> <505978.rc3068847187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505978#discussion_r3069649934
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix b/pkgs/by-name/pr/prometheus-jellyfin-exporter/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      description = "Prometheus exporter for Jellyfin";
> +      homepage = "https://github.com/rebelcore/jellyfin_exporter";
> +      license = lib.licenses.asl20;
> +      maintainers = with lib.maintainers; [ zaz ];
> +      mainProgram = "jellyfin_exporter";
> +    };
> +  };
> +  testpkg = buildGoModule (baseAttrs // { buildTestBinaries = true; });

What I mean is that this let block obviously works, but struck me as odd stylistically. I was wondering if using a `finalAttrs` approach for the passthru would be cleaner here.
