From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Fri, 20 Mar 2026 23:16:37 +0000
Message-ID: <498033.rc2968349695@nixpkgs.nixlore.dev>
In-Reply-To: <498033.rc2961254090@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev> <498033.rc2961254090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#discussion_r2968349695
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/with-workloads.nix b/pkgs/development/compilers/dotnet/with-workloads.nix
> @@ -0,0 +1,238 @@
> [...]
> +    ) workloadIds
> +  );
> +
> +  # Look up each pack's fetch info from the hash table.
> +  packInfos = map (key: workloadData.packHashes.${key}) resolvedPackKeys;
> +
> +  # Fetch each pack as a nupkg and install it into the packs root layout.
> +  mkPack =

Yes, it looks like it is possible. The main sticking point is `fetchNupkg` expects packages to be under `share/nuget/packages/`, but workloads need them to be in `share/dotnet/packs`
