From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stirling-pdf: 1.5.0 -> 2.3.0
Date: Mon, 12 Jan 2026 15:28:38 +0000
Message-ID: <465183.c3739138475@nixpkgs.nixlore.dev>
In-Reply-To: <465183@nixpkgs.nixlore.dev>
References: <465183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465183#issuecomment-3739138475
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Such is the way of nixpkgs...

If you really don't want to do deal with the extra downloads, just copy the entire stirling-pdf directory from nixpkgs into your config and add
```
environment.systemPackages = [
  # some other packages
  # ...
  (pkgs.callPackage ./path-to-copied-dir/package.nix {})
];
```

Or if you want to test out the module, then
```
services.stirling-pdf = {
  enable = true;
  package = pkgs.callPackage ./path-to-copied-dir/package.nix {};
  # other options ....
};
```

(I'm just writing this from memory, maybe I messed something up)
