From: "Amphiboly" <Amphiboly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/noctalia-greeter: greeter finds no sessions (session dirs not passed via XDG_DATA_DIRS)
Date: Wed, 04 Nov 2026 23:52:35 +0000
Message-ID: <582861.c6645495806@nixpkgs.nixlore.dev>
In-Reply-To: <582861@nixpkgs.nixlore.dev>
References: <582861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582861#issuecomment-6645495806
X-GitHub-Login: Amphiboly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking. To clarify: I'm not setting `sessionPackages` by hand; the umbriel module sets it, and I worded step 1 badly. The same thing happens with nixpkgs' own `programs.umbriel`. A minimal config with only

```nix
programs.umbriel.enable = true;
services.displayManager.noctalia-greeter.enable = true;
```

evaluates to an `environment.pathsToLink` with neither `/share/wayland-sessions` nor `/share`, and a greetd command of plain `noctalia-greeter-session`. So `/run/current-system/sw/share/wayland-sessions` doesn't exist, and the greeter has no `XDG_DATA_DIRS` pointing at `sessionData.desktops`.

My guess is that something else in your config links that directory. In nixpkgs that's `programs.uwsm` (it adds `/share/wayland-sessions` to `pathsToLink`), or any module that links all of `/share`, such as Plasma 6. Adding `programs.uwsm.enable = true` to the minimal config above makes the path appear. Could you check whether `/run/current-system/sw/share/wayland-sessions` exists on your machine, and whether you have uwsm enabled?

Passing `sessionData.desktops` via `XDG_DATA_DIRS`, as upstream's flake module does, would make the greeter independent of what else happens to be linked.
