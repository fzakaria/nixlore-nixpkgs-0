From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.detect-secrets: disable tests for optional dependencies
Date: Fri, 25 Sep 2026 11:24:27 +0000
Message-ID: <544215.r5317059807@nixpkgs.nixlore.dev>
In-Reply-To: <544215@nixpkgs.nixlore.dev>
References: <544215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544215#pullrequestreview-5317059807
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Reproduced the error, diff between the package from this PR and master:

```
nix-diff /nix/store/99ck0s5ypyd94lpja7x00graabcwmn87-python3.14-detect-secrets-1.5.0.drv /nix/store/2zhpm17y945hqjm1y75q0agmz3hdirl1-python3.14-detect-secrets-1.5.0.drv
--- /nix/store/99ck0s5ypyd94lpja7x00graabcwmn87-python3.14-detect-secrets-1.5.0.drv
+++ /nix/store/2zhpm17y945hqjm1y75q0agmz3hdirl1-python3.14-detect-secrets-1.5.0.drv
Environment:
  disabledTestPaths:
    +
```

So this PR just set `disabledTestPaths` to an empty list

---

Tested builds using

```nix
let
  pkgsLinux = import ./. { system = "x86_64-linux"; };
  pkgsAarch = import ./. { system = "aarch64-linux"; };
  pkgsDarwin = import ./. { system = "aarch64-darwin"; };

  mkPkg = pkgs: [
    {
      name = pkgs.hostPlatform.system + "_false_false";
      path = (
        pkgs.python3Packages.detect-secrets.override {
          withGibberish = false;
          withWordList = false;
        }
      );
    }
    {
      name = pkgs.hostPlatform.system + "_true_false";
      path = (
        pkgs.python3Packages.detect-secrets.override {
          withGibberish = true;
          withWordList = false;
        }
      );
    }
    {
      name = pkgs.hostPlatform.system + "_false_true";
      path = (
        pkgs.python3Packages.detect-secrets.override {
          withGibberish = false;
          withWordList = true;
        }
      );
    }
  ];
in
pkgsLinux.linkFarm "eofkofe" (mkPkg pkgsLinux ++ mkPkg pkgsAarch ++ mkPkg pkgsDarwin)
```

Reviewed-by: PerchunPak <PerchunPak@users.noreply.github.com>
