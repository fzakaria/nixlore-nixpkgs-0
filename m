From: "SemMulder" <SemMulder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: actual-server 25.12.0: service fails to start
Date: Thu, 01 Jan 2026 15:11:20 +0000
Message-ID: <475898.c3703811045@nixpkgs.nixlore.dev>
In-Reply-To: <475898@nixpkgs.nixlore.dev>
References: <475898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475898#issuecomment-3703811045
X-GitHub-Login: SemMulder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding `nodejs` like so is not enough:

```nix
actual-server.override {
  yarn-berry_4 = yarn-berry_4.override { nodejs = nodejs_22; };
}
```

This is because `nodejs-24.12.0` is still pulled in via `yarn-berry_4.yarnBerryConfigHook`:

```console
$ nix why-depends --derivation /nix/store/rjk70c5iiwsqqjby60h6wzlba3bs8ljw-actual-server-25.12.0 /nix/store/pq5996xinzcns0k5la4xhmlwzwgz2w6s-nodejs-24.12.0-source
/nix/store/b0qfz0yrrgxiii8gfvr7764avp6y1sjr-actual-server-25.12.0.drv
└───/nix/store/6d6jxzrcfkh75s8sv35wwrl0a7qh2axj-yarn-berry-config-hook.drv
    └───/nix/store/2fxzdc3p2ss7jv9dnz1azdl4ny9b2p8r-nodejs-24.12.0-source.drv
```
