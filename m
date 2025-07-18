From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Fri, 18 Jul 2025 09:16:56 +0000
Message-ID: <426308.rc2215539033@nixpkgs.nixlore.dev>
In-Reply-To: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r2215539033
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +      substituteInPlace $out/lib/${pname}/config.sh \
> +          --replace-fail './bin/Agent.Listener' "$out/bin/Agent.Listener"
> +
> +      substituteInPlace $out/lib/${pname}/run.sh --replace-fail '"$DIR"/bin/' '"$DIR"/'
> +
> +      substituteInPlace $out/lib/${pname}/config.sh \
> +        --replace 'command -v ldd' 'command -v ${glibc.bin}/bin/ldd' \
> +        --replace 'ldd ./bin' '${glibc.bin}/bin/ldd ${dotnet-runtime}/share/dotnet/shared/Microsoft.NETCore.App/${dotnet-runtime.version}/' \

```suggestion
        --replace 'ldd ./bin' '${lib.getBin glibc}/bin/ldd ${dotnet-runtime}/share/dotnet/shared/Microsoft.NETCore.App/${dotnet-runtime.version}/' \
```
safer to use this
