From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gwenhywfar,libchipcard,aqbanking: migrate to by-name, add updateScript
Date: Sun, 17 May 2026 08:30:37 +0000
Message-ID: <517721.r4305082357@nixpkgs.nixlore.dev>
In-Reply-To: <517721@nixpkgs.nixlore.dev>
References: <517721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517721#pullrequestreview-4305082357
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Again, it's a nit (which is why I'm approving anyway), but I'd still put the update script in a separate file at eg. `pkgs/by-name/aq/aqbanking/update.nix` and call that from the corresponding packages with parameters eg. like this:

```nix
passthru.updateScript = callPackage ../../aq/aqbanking/update.nix {
  packageName = "gwenhywfar";
};
```

This way we don't need to maintain the update script at three places.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
