From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk,-notification,-ui}: modernize
Date: Sat, 31 Oct 2026 22:37:51 +0000
Message-ID: <580322.c6550075392@nixpkgs.nixlore.dev>
In-Reply-To: <580322@nixpkgs.nixlore.dev>
References: <580322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580322#issuecomment-6550075392
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried it out on nvidia with the following config:
```nix
{
  disabledModules = [ "programs/gpu-screen-recorder.nix" ];

  imports = [ "${inputs.nixpkgs-gsr}/nixos/modules/programs/gpu-screen-recorder.nix" ];

  programs.gpu-screen-recorder = {
    enable = true;
    ui.enable = true;
    gtk.enable = true;
  };

  nixpkgs.overlays =
    let
      pkgs-gsr = import inputs.nixpkgs-gsr { system = "x86_64-linux"; };
    in
    [
      (_: _: {
        gpu-screen-recorder = pkgs-gsr.gpu-screen-recorder.override {
          ffmpeg = pkgs-gsr.ffmpeg_8;
        };
        inherit (pkgs-gsr)
          gpu-screen-recorder-ui
          gpu-screen-recorder-notification
          gpu-screen-recorder-gtk
          ;
      })
    ];
}
```

I was also getting the same warning as @Mistyttm , so I just used ffmpeg_8 instead of the default ffmpeg_9.
The warning was gone after that.
