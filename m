From: "ZenIsBestWolf" <ZenIsBestWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 05:54:32 +0000
Message-ID: <459868.rc2507621530@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2507592339@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2507592339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507621530
X-GitHub-Login: ZenIsBestWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  };
> +
> +  dotnetSdk = dotnet.sdk;
> +  nugetDeps = ./deps.json;
> +  dotnetRuntime = dotnet.runtime;
> +  projectFile = "src/Baballonia.Desktop/Baballonia.Desktop.csproj";
> +
> +  runtimeDeps = baballoniaPrograms;

This is not the case, without these programs passed as runtime deps, USB detection of devices does not function.

Perhaps a subset of these programs could be utilized, but these runtime deps cannot be removed entirely.
