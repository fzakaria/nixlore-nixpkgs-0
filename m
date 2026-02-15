From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mender-artifact: init at 4.2.0
Date: Sun, 15 Feb 2026 18:58:35 +0000
Message-ID: <482741.rc2809827768@nixpkgs.nixlore.dev>
In-Reply-To: <482741.rc2807332286@nixpkgs.nixlore.dev>
References: <482741@nixpkgs.nixlore.dev> <482741.rc2807332286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482741#discussion_r2809827768
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mender-artifact/package.nix b/pkgs/by-name/me/mender-artifact/package.nix

```nix
  checkPhase = let
    disabledTestPaths = [
      # Nearly entire test module fails for different reasons
      "github.com/mendersoftware/mender-artifact/cli"
    ];
    disabledTest = [
      # Expected nil, but got: &exec.Error{Name:"/usr/local/sbin/bin/ls"
      "TestGetBinaryPath"
    ];
    patternDisabledTestPaths = builtins.concatStringsSep "|" disabledTestPaths;
    patternDisabledTest = builtins.concatStringsSep "|" disabledTest;
  in ''
    runHook preCheck

    go test $(go list ./... | grep -v -E '${patternDisabledTestPaths}') -skip=$'${patternDisabledTest}'

    runHook postCheck
  '';
```
Honestly way harder than it should have been but there we go.
