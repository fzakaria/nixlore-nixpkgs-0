From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kawa: init at 3.1.1
Date: Tue, 29 Jul 2025 03:49:44 +0000
Message-ID: <429133.rc2238357361@nixpkgs.nixlore.dev>
In-Reply-To: <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
References: <429133@nixpkgs.nixlore.dev> <429133.patch.defecd64a3ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429133#discussion_r2238357361
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kawa/package.nix b/pkgs/by-name/ka/kawa/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    mkdir -p $out/bin
> +    makeWrapper ${jdk11}/bin/java $out/bin/kawa \
> +      --add-flags "-jar $out/share/java/kawa.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
