From: "alsaghir" <alsaghir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-toolbox: 3.1.0.62320 -> 3.4.3.81140
Date: Thu, 18 Dec 2025 14:02:40 +0000
Message-ID: <467613.c3670433858@nixpkgs.nixlore.dev>
In-Reply-To: <467613@nixpkgs.nixlore.dev>
References: <467613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467613#issuecomment-3670433858
X-GitHub-Login: alsaghir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure how this is tested but just FYI in case more experienced dev than me look into this, I found that trying to make overlay to accelerate working with newer version locally having a trouble extracting the .desktop in

```nix
extraInstallCommands = ''
        install -Dm0644 ${src}/bin/jetbrains-toolbox.desktop -t $out/share/applications
        install -Dm0644 ${src}/bin/toolbox-tray-color.png $out/share/pixmaps/jetbrains-toolbox.png
      '';
```

What worked with latest version at this time (3.1.2.64642) is

```nix
extraInstallCommands = ''
              install -Dm0644 ${src}/jetbrains-toolbox-${version}/bin/jetbrains-toolbox.desktop -t $out/share/applications
              install -Dm0644 ${src}/jetbrains-toolbox-${version}/bin/toolbox-tray-color.png $out/share/pixmaps/jetbrains-toolbox.png
            '';
```

Reference
https://github.com/alsaghir/nix-config/blob/main/overlays/jetbrains-toolbox.nix
