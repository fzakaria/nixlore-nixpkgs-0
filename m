From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: homepage-dashboard: dir for images is missing
Date: Sun, 26 Oct 2025 20:13:06 +0000
Message-ID: <455687.c3448894915@nixpkgs.nixlore.dev>
In-Reply-To: <455687@nixpkgs.nixlore.dev>
References: <455687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455687#issuecomment-3448894915
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you using the nixos service? It's not clear from your description / usage of YAML rather than nix to configure `homepage-dashboard`. 

The path you need to get the image into is `$out/share/homepage/public` which is where the path in the settings is relative to. `$out` being the nix store path. One way to do this is to add the following overlay (assuming that your desired `background.png` is next to the file where you add the overlay). 

```
final: prev: {
  homepage-dashboard = prev.homepage-dashboard.overrideAttrs (oldAttrs: {
    postInstall = ''
      mkdir -p $out/share/homepage/public/images
      ln -s ${./background.png} $out/share/homepage/public/images/background.png
    '';
  });
}
```

You could replace `${./background.png}` in the above with any path to an image you'd prefer.

Then set 
```
services.homepage-dashboard.settings.background = "/images/background.png";
```
or do this via the YAML files as you are right now.
