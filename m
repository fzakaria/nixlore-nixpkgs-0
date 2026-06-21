From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jack-client: init at 0.5.5
Date: Sun, 21 Jun 2026 05:04:29 +0000
Message-ID: <533115.rc3447933903@nixpkgs.nixlore.dev>
In-Reply-To: <533115.rc3445714600@nixpkgs.nixlore.dev>
References: <533115@nixpkgs.nixlore.dev> <533115.rc3445714600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533115#discussion_r3447933903
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  pname = "jack-client";
> +  version = "0.5.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.7";
> +
> +  # Sources are also available here:
> +  # https://github.com/spatialaudio/jackclient-python/

@thunze I added the test hook too. I had to add a dummy JACK server in the check phase so the tests can be performed:

``` nix
  nativeCheckInputs = [
    pytestCheckHook
    jack2 # jackd
    jack-example-tools # jack_lsp
  ];

  preCheck = ''
    export JACK_NO_AUDIO_RESERVATION=1
    export JACK_PROMISCUOUS_SERVER=1
    export JACK_DEFAULT_SERVER=nix-build

    cleanup() {
      if [[ -n "''${jackd_pid:-}" ]]; then
        kill -- "$jackd_pid" || true
        wait -- "$jackd_pid" || true
      fi
    }

    trap cleanup EXIT

    # Starting a dummy JACK server for the tests
    jackd --no-realtime -n "$JACK_DEFAULT_SERVER" -d dummy -r 48000 -p 1024 &
    jackd_pid=$!

    # Wait until JACK server is accepting JACK clients.
    for i in {0..100}; do
      if jack_lsp &>/dev/null; then break; fi
      sleep .1s
    done
  '';
```
