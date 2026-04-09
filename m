From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.reactivex: support python 3.14
Date: Thu, 09 Apr 2026 22:14:08 +0000
Message-ID: <508007.rc3060945954@nixpkgs.nixlore.dev>
In-Reply-To: <508007.rc3060753697@nixpkgs.nixlore.dev>
References: <508007@nixpkgs.nixlore.dev> <508007.rc3060753697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508007#discussion_r3060945954
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/tests.nix b/pkgs/servers/home-assistant/tests.nix
> @@ -172,6 +172,13 @@ let
> [...]
>      ];
> +    influxdb = [
> +      # These tests fail because they check for the number of warnings in the
> +      # logs and there is an extra warning in the logs:
> +      # `WARNING:aiohttp_fast_zlib:zlib_ng and isal are not available, falling back to zlib, performance will be degraded.`
> +      "tests/components/influxdb/test_sensor.py::test_state_for_no_results"
> +      "tests/components/influxdb/test_sensor.py::test_state_matches_first_query_result_for_multiple_return"
> +    ];

Hmm, upstream homeassistant doesn't seem to install the `isal` and `zlib_ng` extras of `aiohttp-fast-zlib`, so I guess the safe call would be to just follow what upstream does.
