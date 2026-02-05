From: "GamerBene19" <GamerBene19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/uwsm: Could not find entry
Date: Thu, 05 Feb 2026 16:14:29 +0000
Message-ID: <485123.c3854681207@nixpkgs.nixlore.dev>
In-Reply-To: <485123@nixpkgs.nixlore.dev>
References: <485123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485123#issuecomment-3854681207
X-GitHub-Login: GamerBene19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@GamerBene19](https://github.com/GamerBene19) Here's the relevant section which adds that directory. It's conditional on `services.displayManager.enable` being true.
> 
> [nixpkgs/nixos/modules/services/display-managers/default.nix](https://github.com/NixOS/nixpkgs/blob/dff624a8c888d98be1a7648651f0fa8e0cc43acf/nixos/modules/services/display-managers/default.nix#L218-L220)
> 
> Lines 218 to 220 in [dff624a](/NixOS/nixpkgs/commit/dff624a8c888d98be1a7648651f0fa8e0cc43acf)
>  environment.sessionVariables.XDG_DATA_DIRS = lib.mkIf (cfg.sessionPackages != [ ]) [ 
>    "${cfg.sessionData.desktops}/share" 
>  ]; 
> 
> I have no idea why any of this was changed, but it seems like if UWSM is not meant to be used with `displayManager`, then it's module will have to be changed to handle it's `waylandCompositors` option independently of it.

Do you also know why setting `services.displayManager.enable` to true breaks tty1 as described by OP?
(disclaimer: have not tested this myself)
Isn't this simply what uwsm did before?
