From: "ricardomaps" <ricardomaps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hevel: init at 0-unstable-2026-05-07, neuswc: init at 0-unstable-2026-10-02, neuwld: init at 0-unstable-2026-08-13, nixos/hevel: init
Date: Fri, 20 Mar 2026 17:50:26 +0000
Message-ID: <501543.r3983122658@nixpkgs.nixlore.dev>
In-Reply-To: <501543@nixpkgs.nixlore.dev>
References: <501543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501543#pullrequestreview-3983122658
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the neuswc meson options lists xwayland and udev as features, it would be nice to add it to the derivation. they're both automatically enabled by the build upon finding the packages are present so it's simple enough, you just need something like this:
```nix
{
  #... the inputs to the derivation
  xwaylandSupport ? true,
}:
```
```nix
  buildInputs = [
    # ... the buildInputs minus the optional xwayland ones
  ]
  ++ lib.optionals xwaylandSupport [ xwayland libxcb-utils libxcb-wm ];
```

and similarly for udev

```nix
{
  #...
  udevSupport ? true,
}:
```
```nix
  buildInputs = [
    # ...
  ]
  ++ lib.optionals udevSupport [ libinput udev ];
```

i have something like this on my [repo](https://github.com/ricardomaps/neu-nix/tree/main/packages)

Also, the option "extra" on neuswc is by default true, which makes it so swcsnap is also built, you might want to either disable it or make it an optional like the above and definitely set the meta.mainProgram to "swc-launch"
