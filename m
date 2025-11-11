From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrsc-launcher: init at 5.29.0
Date: Tue, 11 Nov 2025 23:44:16 +0000
Message-ID: <460098.rc2516193530@nixpkgs.nixlore.dev>
In-Reply-To: <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
References: <460098@nixpkgs.nixlore.dev> <460098.patch.8476942144c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460098#discussion_r2516193530
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openrsc-launcher/package.nix b/pkgs/by-name/op/openrsc-launcher/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    cd ./PC_Launcher && ant
> +    mkdir -p $out/share/pixmaps $out/share/applications
> +    cp vet.rsc.OpenRSC.Launcher.svg $out/share/pixmaps
> +    cp vet.rsc.OpenRSC.Launcher.desktop $out/share/applications
> +    cp OpenRSC.jar $out/share
> +    makeWrapper ${jdk17}/bin/java $out/bin/openrsc \
> +      --add-flags "-jar $out/share/OpenRSC.jar --dir ~/.local/share/openrsc --no-update"
> +  '';

```suggestion
  buildInputs = [
    jdk17
  ];

  nativeBuildInputs = [
    ant
    makeWrapper
  ];

  buildPhase = ''
    cd ./PC_Launcher && ant
    mkdir -p $out/share/pixmaps $out/share/applications
    cp vet.rsc.OpenRSC.Launcher.svg $out/share/pixmaps
    cp vet.rsc.OpenRSC.Launcher.desktop $out/share/applications
    cp OpenRSC.jar $out/share
    makeWrapper ${jdk17}/bin/java $out/bin/openrsc \
      --add-flags "-jar $out/share/OpenRSC.jar --dir ~/.local/share/openrsc --no-update"
  '';
```
