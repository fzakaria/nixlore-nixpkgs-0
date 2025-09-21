From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetuml: init at 3.9
Date: Sun, 21 Sep 2025 22:40:44 +0000
Message-ID: <445085.rc2366424539@nixpkgs.nixlore.dev>
In-Reply-To: <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
References: <445085@nixpkgs.nixlore.dev> <445085.patch.ca1deead6800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445085#discussion_r2366424539
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jetuml/package.nix b/pkgs/by-name/je/jetuml/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mkdir -p $out/bin $out/share/java $out/share/icons
> +
> +    cp -r ${desktopItem}/share/applications $out/share/
> +
> +    jar xf $src jet.png
> +    cp jet.png $out/share/icons/jet.png
> +
> +    ln -s $src $out/share/java/JetUML-${version}.jar

Shouldn't make a symlink to the source cause that will just add an unnecessary dependency. 
```suggestion
    install -Dm444 $src $out/share/java/JetUML-${version}.jar
```
