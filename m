From: "bobberb" <bobberb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ortie: init at 2.1.0
Date: Wed, 12 Aug 2026 01:45:45 +0000
Message-ID: <551635.r4912259400@nixpkgs.nixlore.dev>
In-Reply-To: <551635@nixpkgs.nixlore.dev>
References: <551635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551635#pullrequestreview-4912259400
X-GitHub-Login: bobberb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things, both in the `let` block.

`hasNotifyFeature` is inverted. `notify` isn't a default feature:

```toml
default = ["rustls-ring"]
notify = ["dep:notify-rust"]
```

so `!buildNoDefaultFeatures || elem "notify" buildFeatures` is `true` on a stock build and dbus lands in `buildInputs` for nothing. `hasNativeTlsFeature` right above has the right shape:

```nix
hasNotifyFeature = builtins.elem "notify" buildFeatures;
```

Second, `dbus'` rebuilds dbus everywhere, not just aarch64-linux. `dbus` has no `env.NIX_CFLAGS_COMPILE`, so elsewhere the override sets it to `""`, which is still a new derivation:

```
orig=/nix/store/zzhqvylh321z724a4qr8pi0d08c03cca-dbus-1.16.2.drv
overridden=/nix/store/gscviih45paps8yi3k61qmiqgq9hkb2k-dbus-1.16.2.drv
SAME=NO
```

With the first one unfixed that hits every default linux/darwin build. `nixpkgs-review` wouldn't show it since it only lists the changed attrs, not transitive rebuilds. Gating the override fixes it:

```nix
dbus' =
  if isLinux && isAarch64 then
    dbus.overrideAttrs (old: {
      env = (old.env or { }) // {
        NIX_CFLAGS_COMPILE = (old.env.NIX_CFLAGS_COMPILE or "") + " -mno-outline-atomics";
      };
    })
  else
    dbus;
```

Rest looks good, matches himalaya closely.
