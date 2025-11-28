From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-env: wrap python executable with --resolve-argv0
Date: Fri, 28 Nov 2025 01:29:03 +0000
Message-ID: <462090.c3587647622@nixpkgs.nixlore.dev>
In-Reply-To: <462090@nixpkgs.nixlore.dev>
References: <462090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462090#issuecomment-3587647622
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI workaround:
Tracker: https://nixpk.gs/pr-tracker.html?pr=462090

```nix
  # https://github.com/NixOS/nixpkgs/pull/462090
  horribleHackToFixPythonWithPackages =
    ppkgs:
    ppkgs.overrideAttrs (oldAttrs: {
      postBuild =
        assert !(lib.hasInfix "--resolve-argv0" oldAttrs.postBuild);
        lib.replaceString "--inherit-argv0" "--inherit-argv0 --resolve-argv0" oldAttrs.postBuild;
    });
```
