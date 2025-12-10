From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.{promtheus,-app}: 1.2 -> 1.3
Date: Wed, 10 Dec 2025 13:09:06 +0000
Message-ID: <469177.c3637019469@nixpkgs.nixlore.dev>
In-Reply-To: <469177@nixpkgs.nixlore.dev>
References: <469177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469177#issuecomment-3637019469
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin error caused by mirage-crypto-rng

see https://github.com/NixOS/nixpkgs/issues/359193

```console
error: Cannot build '/nix/store/8d16zgrw9hjv5ky65fa29lh3z6m35vri-ocaml5.3.0-mirage-crypto-rng-2.0.2.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/m33fbwghxj8c2wvqvk4bfdix7s75fxn0-ocaml5.3.0-mirage-crypto-rng-2.0.2
       Last 25 log lines:
       > setting SOURCE_DATE_EPOCH to timestamp 1755851644 of file "mirage-crypto-2.0.2/tests/x25519_test.json"
       > Running phase: patchPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > Warning: Cache directories could not be created: Operation not permitted;
       > disabling cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > buildPhase completed in 33 seconds
       > Running phase: checkPhase
       > Warning: Cache directories could not be created: Operation not permitted;
       > disabling cache
       > Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
       > created
       > File "tests/dune", line 34, characters 7-19:
       > 34 |  (name test_entropy)
       >             ^^^^^^^^^^^^
       > (cd _build/default/tests && ./test_entropy.exe)
       > 50a6 aaf7 Fatal error: exception Failure("same data from timer at 6")
       > (cd _build/default/tests && ./test_random_runner.exe)
       > .........
       > Ran: 9 tests in: 0.26 seconds.
       > OK
       >
       For full logs, run:
         nix log /nix/store/8d16zgrw9hjv5ky65fa29lh3z6m35vri-ocaml5.3.0-mirage-crypto-rng-2.0.2.drv
```
