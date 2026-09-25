From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goredo: 2.6.0 -> 2.10.0, modernize, update homepage and source URL
Date: Fri, 25 Sep 2026 14:27:17 +0000
Message-ID: <527897.c5834059695@nixpkgs.nixlore.dev>
In-Reply-To: <527897@nixpkgs.nixlore.dev>
References: <527897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527897#issuecomment-5834059695
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please update the `checkPhase` like so:
```nix
  checkPhase = ''
    runHook preCheck
    export PATH="$GOPATH/bin:$PATH"

    # Patch generated perl script by hand as patchShebangs is not available during test execution
    sed -i 's,/usr/bin/env perl,${lib.getExe perl},' t/goredo-executable-rel.t

    (cd t; prove -f .)
    runHook postCheck
  '';
```
