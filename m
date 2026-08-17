From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tuigreet: Session list empty since update to 0.11.0
Date: Mon, 17 Aug 2026 10:47:10 +0000
Message-ID: <553601.c5315047132@nixpkgs.nixlore.dev>
In-Reply-To: <553601@nixpkgs.nixlore.dev>
References: <553601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/553601#issuecomment-5315047132
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did this work in the past?

`tuigreet` on NixOS requires the following flag due to its non-standard root layout:
```nix
--sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions
```

Making this the package's default is impossible because:
1. On NixOS, the path is generation-specific.
2. Outside of NixOS, such path does not exist.

We could potentially create a `tuigreet` _module_ that would partially configure greetd for you:

```nix
services.greetd = {
  enable = true;
  useTextGreeter = true;
  settings.default_session.command = "${lib.getExe pkgs.tuigreet} --sessions ${config.services.displayManager.sessionData.desktops}/share/wayland-sessions";
};
```

---

_Aside_

Here is what `config.services.displayManager.sessionData.desktops` should resolve to, based on observations on my own workstation:

```console
$ nix eval --json '.#nixosConfigurations.myhost.config.services.displayManager.sessionData.desktops'
"/nix/store/j3pr3x987xd8if3llr0ayjnhnwvi49yz-desktops"
```

```console
$ tree /nix/store/j3pr3x987xd8if3llr0ayjnhnwvi49yz-desktops
/nix/store/j3pr3x987xd8if3llr0ayjnhnwvi49yz-desktops
└── share
    ├── wayland-sessions
    │   └── niri.desktop -> /nix/store/v8pcd6q95cjkbb2df84fs8zkm8ynykw3-niri-26.04/share/wayland-sessions/niri.desktop
    └── xsessions
```

```console
$ nixos-option --flake '.#myhost' services.greetd.settings
Value:
  {
    default_session = {
      command = "/nix/store/gqnsagqnvp5z51zaqh1gzfm6b415g4cx-tuigreet-0.11.0/bin/tuigreet --sessions /nix/store/j3pr3x987xd8if3llr0ayjnhnwvi49yz-desktops/share/wayland-sessions";
      user = "greeter";
    };
    terminal = {
      vt = 1;
    };
  }
```
