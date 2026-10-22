From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miri: init at 0.1.3
Date: Thu, 22 Oct 2026 22:03:11 +0000
Message-ID: <576598.c6352297097@nixpkgs.nixlore.dev>
In-Reply-To: <576598@nixpkgs.nixlore.dev>
References: <576598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576598#issuecomment-6352297097
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this get launched by niri on startup? Or how does that work?

Typical usage to get it the environment it needs looks like

```kdl
spawn-sh-at-startup "miri service start"
```

in Niri's kdl conf, or 

```nix
home-manager.users.foo.wayland.windowManager.niri = {
  # ...
  settings = {
    _children = [
      { spawn-sh-at-startup = ''miri service start''; }
    ];
```

if using home-manager (Niri module only on unstable at present, will be in 26.11).

My personal config runs the service on start [here](https://git.ian.works/ian/nixos-config/src/commit/95ac66dff11e3db66c34cb44291e086e740c2505/modules/desktop/niri.nix#L35) and binds a key to send a command from the client [here](https://git.ian.works/ian/nixos-config/src/commit/95ac66dff11e3db66c34cb44291e086e740c2505/modules/desktop/niri.nix#L114).
