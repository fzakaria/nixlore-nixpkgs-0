From: "TimQuelch" <TimQuelch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: XDG_CURRENT_DESKTOP set to start-hyprland when starting with UWSM
Date: Tue, 27 Jan 2026 01:43:01 +0000
Message-ID: <476375.c3802629552@nixpkgs.nixlore.dev>
In-Reply-To: <476375@nixpkgs.nixlore.dev>
References: <476375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476375#issuecomment-3802629552
X-GitHub-Login: TimQuelch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still running into issues even after https://github.com/NixOS/nixpkgs/pull/478472, especially if using auto login, you may also need to set

```  nix
services.displayManager.defaultSession = "hyprland-uwsm";
```
This is because the automatic selection of the default session uses the non uwsm session unless you explicitly specify the session.
https://github.com/NixOS/nixpkgs/blob/e12e33eb58f53bb6db140412b49dde7b8c69f3bb/nixos/modules/services/display-managers/default.nix#L241-L252
