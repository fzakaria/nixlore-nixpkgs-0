From: "doofy" <doofy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.displayManager.gdm: GDM shows black screen after updating to 50.0
Date: Thu, 28 May 2026 12:37:32 +0000
Message-ID: <523332.c4564037343@nixpkgs.nixlore.dev>
In-Reply-To: <523332@nixpkgs.nixlore.dev>
References: <523332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523332#issuecomment-4564037343
X-GitHub-Login: doofy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround: switch to sddm which uses UWSM

configuration.nix:
services.displayManager.sddm = {                                                
  enable = true;                                                                
  wayland.enable = true;                                                        
};
programs.hyprland = {                                                           
  enable = true;                                                                
  withUWSM = true;                                                              
}; 

home manager:
  wayland.windowManager.hyprland = {
    enable = true;
    systemd.enable = false;
};
