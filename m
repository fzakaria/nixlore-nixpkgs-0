From: "basbebe" <basbebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnuradio
Date: Mon, 12 Jan 2026 10:04:10 +0000
Message-ID: <479296.c3737752336@nixpkgs.nixlore.dev>
In-Reply-To: <479296@nixpkgs.nixlore.dev>
References: <479296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479296#issuecomment-3737752336
X-GitHub-Login: basbebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround:

```nix
(gnuradio.overrideAttrs (
  _: _: {
    outputs = [ "out" ];
    extraPackages = with gnuradioPackages; [
        osmosdr
        limesdr
    ];
    # extraPythonPackages = with gnuradio.python.pkgs; [
    #   numpy
    # ];
  }
))
```
