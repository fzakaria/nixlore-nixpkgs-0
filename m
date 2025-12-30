From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/uwsm: set default for waylandCompositors
Date: Tue, 30 Dec 2025 20:40:26 +0000
Message-ID: <474174.c3700525454@nixpkgs.nixlore.dev>
In-Reply-To: <474174@nixpkgs.nixlore.dev>
References: <474174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474174#issuecomment-3700525454
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess then we could do something like

```nix
lib.mkIf !config.services.displayManager.enable {
 environment.sessionVariables.XDG_DATA_DIRS = lib.mkIf (cfg.sessionPackages != [ ]) [ 
   "${cfg.sessionData.desktops}/share" 
 ];
 # or
 environment.pathsToLink = [ "/share/wayland-sessions" ];
}
```

What do you prefer? Also, @johnrtitor @kai-tub what do you think?
