From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trimmomatic: 0.39 -> 0.40
Date: Fri, 03 Oct 2025 11:25:17 +0000
Message-ID: <435542.rc2401579705@nixpkgs.nixlore.dev>
In-Reply-To: <435542.patch.de7254f98c78@nixpkgs.nixlore.dev>
References: <435542@nixpkgs.nixlore.dev> <435542.patch.de7254f98c78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435542#discussion_r2401579705
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
> @@ -1,70 +1,49 @@
> [...]
>  
> -    install -Dm644 dist/jar/trimmomatic-*.jar -t $out/share/trimmomatic
> +    install -Dm644 target/trimmomatic-${version}.jar -t $out/share/trimmomatic
>      cp -r adapters $out/share/trimmomatic
>  
> -    makeWrapper ${jre}/bin/java $out/bin/trimmomatic \
> -        --add-flags "-jar $out/share/trimmomatic/trimmomatic-*.jar"
> +    makeWrapper ${lib.getBin jre_minimal}/bin/java $out/bin/trimmomatic \

You are sure we do not need any other modules? Did you run most functions of the program without crashing?
