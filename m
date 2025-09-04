From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Partially_revert_"ArchiSteamFarm:_publish_plugi?= =?utf-8?q?ns_with_dotnetInstallP=E2=80=A6?=
Date: Thu, 04 Sep 2025 12:47:55 +0000
Message-ID: <439975.rc2322007343@nixpkgs.nixlore.dev>
In-Reply-To: <439975.patch.4a7fd7f12b3f@nixpkgs.nixlore.dev>
References: <439975@nixpkgs.nixlore.dev> <439975.patch.4a7fd7f12b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439975#discussion_r2322007343
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -63,22 +63,22 @@ buildDotnetModule rec {
> [...]
> +  postInstall = ''
>      buildPlugin() {
>        echo "Publishing plugin $1"
> -      dotnetProjectFiles=("$1")
> -      dotnetInstallPath="$out/lib/ArchiSteamFarm/plugins/$1"
> -      dotnetInstallPhase
> +      dotnet publish $1 -p:ContinuousIntegrationBuild=true -p:Deterministic=true \
> +        --output $out/lib/ArchiSteamFarm/plugins/$1 --configuration Release \

```suggestion
        --output $out/lib/ArchiSteamFarm/plugins/$1 --configuration Release \
        --no-restore --no-build --runtime $dotnetRuntimeIds \
```

This should avoid a rebuild during publish, and more closely matches what dotnet-hook was doing.  dotnet-hook loops over `dotnetRuntimeIds`, and we could do that here too, but for this package there will only ever be one runtime id in the install phase.
