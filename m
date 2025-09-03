From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {tango-idl, tango-cpp, tango-database, jive}: init
Date: Wed, 03 Sep 2025 12:24:07 +0000
Message-ID: <435928.rc2318803024@nixpkgs.nixlore.dev>
In-Reply-To: <435928.r3180374774@nixpkgs.nixlore.dev>
References: <435928@nixpkgs.nixlore.dev> <435928.r3180374774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435928#discussion_r2318803024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jive-bin/package.nix b/pkgs/by-name/ji/jive-bin/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    mkdir -p $out/bin $out/share/java
> +    cp $src $out/share/java/jive.jar
> +    makeWrapper ${jre}/bin/java $out/bin/jive --add-flags "-classpath $out/share/java/jive.jar jive3.MainPanel"
> +
> +    runHook postInstall
> +  '';
> +  meta = {
> +    description = "A standalone JAVA application designed to browse and edit the static TANGO database";

```suggestion
  version = "7.45";

  src = fetchurl {
    url = "https://repo.maven.apache.org/maven2/org/tango-controls/Jive/${version}/Jive-${version}-jar-with-dependencies.jar";
    hash = "sha256-a/I4jMlTVYWN9zNBQnWbvT2MBHItexnwPly1XyOeR8U=";
  };

  dontUnpack = true;

  nativeBuildInputs = [ makeWrapper ];

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin $out/share/java
    cp $src $out/share/java/jive.jar
    makeWrapper ${jre}/bin/java $out/bin/jive \
      --add-flags "-classpath $out/share/java/jive.jar jive3.MainPanel"

    runHook postInstall
  '';

  meta = {
    description = "Standalone JAVA application designed to browse and edit the static TANGO database";
```
