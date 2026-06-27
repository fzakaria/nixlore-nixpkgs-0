From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gdm+gnome: settings global XDG_CONFIG_HOME breaks gnome-login
Date: Sat, 27 Jun 2026 13:20:57 +0000
Message-ID: <529995.c4817828615@nixpkgs.nixlore.dev>
In-Reply-To: <529995@nixpkgs.nixlore.dev>
References: <529995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529995#issuecomment-4817828615
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow. The cause was me having set custom xdg basedirs in `environment.sessionVariables`. Specifically the option
```nix
environment.sessionVariables.XDG_CONFIG_HOME = "$HOME/config";
```
makes this bug appear.
