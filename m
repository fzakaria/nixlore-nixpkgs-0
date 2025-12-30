From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.2 -> 258.3
Date: Tue, 30 Dec 2025 22:20:21 +0000
Message-ID: <472183.c3700677971@nixpkgs.nixlore.dev>
In-Reply-To: <472183@nixpkgs.nixlore.dev>
References: <472183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472183#issuecomment-3700677971
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @r-vdp ooc how did you patch this in to your nixos config?

```nix
config.systemd.package =
  if pkgs.systemd.version == "258.2" then
    pkgs.systemd.overrideAttrs (
      finalAttrs: _prevAttrs: {
        version = "258.3";
        src = pkgs.fetchFromGitHub {
          owner = "systemd";
          repo = "systemd";
          rev = "v${finalAttrs.version}";
          hash = "sha256-wpg/0z7xrB8ysPaa/zNp1mz+yYRCGyXz0ODZcKapovM=";
        };
      }
    )
  else
    abort "remove systemd package override";
```

When the PR requires a lot of changes to the nix expression or the vendored patches, I'd probably just pull the patch into my config (using `applyPatches`) and go have a coffee or context switch to something else while my system rebuilds. I wouldn't do that for extended periods of time just because it's annoying to do such large rebuilds all the time.
