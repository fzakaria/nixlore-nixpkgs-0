From: "vancluever" <vancluever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] egl-wayland2: init at 1.0.1
Date: Fri, 06 Mar 2026 21:35:08 +0000
Message-ID: <497342.c4014278380@nixpkgs.nixlore.dev>
In-Reply-To: <497342@nixpkgs.nixlore.dev>
References: <497342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497342#issuecomment-4014278380
X-GitHub-Login: vancluever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PS: Despite the docs on the Nvidia side saying so, I could not get the driver to take precedence without doing the following:

```nix
# (config abridged, assume package is declared locally elsewhere)
{
  config = {
    hardware.graphics.extraPackages = [ egl-wayland2 ];
    hardware.nvidia = {
      open = false;
      package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
        version = "580.126.18";
        # ...
        postInstall = ''
          rm $out/share/egl/egl_external_platform.d/10_nvidia_wayland.json
        '';
      };
    };
  };
}
```

Anyone with experience here and any suggestions are appreciated!
