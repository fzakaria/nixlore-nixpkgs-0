From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasticscm-theme: 11.0.16.9890 -> 11.0.16.9915
Date: Mon, 02 Feb 2026 18:25:07 +0000
Message-ID: <486350.r3741186466@nixpkgs.nixlore.dev>
In-Reply-To: <486350@nixpkgs.nixlore.dev>
References: <486350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486350#pullrequestreview-3741186466
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the update and it works fine.

To properly test this update, you need to make sure that you have all `plasticscm`-related updates merged together.

Add @r-ryantm's fork to your local copy of `nixpkgs`:

```bash
$ git remote add r-ryantm https://github.com/r-ryantm/nixpkgs.git
$ git fetch --quiet r-ryantm
```

Create a new branch and merge the updates from all 3 branches:

```bash
$ git switch -C plasticscm
$ git merge --no-edit r-ryantm/auto-update/plasticscm-client-core-unwrapped
$ git merge --no-edit r-ryantm/auto-update/plasticscm-theme
$ git merge --no-edit r-ryantm/auto-update/plasticscm-client-gui-unwrapped
```

Run the binaries:

```bash
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#plasticscm-client-core -- --help
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#plasticscm-client-gui
```

Reviewed-by: musjj <musjj@users.noreply.github.com>
