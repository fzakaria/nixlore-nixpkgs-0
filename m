From: "PlasmaPower" <PlasmaPower@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commafeed: 4.6.0 -> 5.11.1
Date: Sun, 16 Nov 2025 15:17:05 +0000
Message-ID: <448087.rc2532021991@nixpkgs.nixlore.dev>
In-Reply-To: <448087.patch.24c5021e0890@nixpkgs.nixlore.dev>
References: <448087@nixpkgs.nixlore.dev> <448087.patch.24c5021e0890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448087#discussion_r2532021991
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
> @@ -79,21 +83,14 @@ maven.buildMavenPackage {
> [...]
>      mkdir -p $out/bin $out/share
> -    install -Dm644 commafeed-server/target/commafeed.jar $out/share/commafeed.jar
> -    install -Dm644 commafeed-server/config.yml.example $out/share/config.yml
> +    unzip -d $out/share/ commafeed-server/target/commafeed-$version-h2-jvm.zip
>  
>      makeWrapper ${jre}/bin/java $out/bin/commafeed \
> -      --add-flags "-jar $out/share/commafeed.jar"
> +      --add-flags "-jar $out/share/commafeed-$version-h2/quarkus-run.jar"

Do we need `--set-default QUARKUS_DATASOURCE_JDBC_URL 'jdbc:h2:./database/db;DEFRAG_ALWAYS=TRUE'` to maintain the previous db url? The [new default](https://github.com/Athou/commafeed/blob/e5c271ca1c26a1f3f73e0a0bcb0205746edb43b4/commafeed-server/src/main/resources/application.properties#L71) seems to be `./data/db` and I think if we keep the db at the same path it'll migrate it (haven't tried that though).
