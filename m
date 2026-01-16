From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.nix_2_33: init
Date: Fri, 16 Jan 2026 10:40:56 +0000
Message-ID: <471463.c3759382258@nixpkgs.nixlore.dev>
In-Reply-To: <471463@nixpkgs.nixlore.dev>
References: <471463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471463#issuecomment-3759382258
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this update broke `contentAddressedByDefault = true;` systems again. Simple reproducer against `nixosTests`:

`2.33.1` fails as:

```
$ nix build --no-link -f. nixosTests.boot.uefiUsb --arg config '{ contentAddressedByDefault = true; }'
evaluation warning: The user 'root' has multiple of the options
                    `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
                    & `hashedPasswordFile` set to a non-null value.

                    If multiple of these password options are set at the same time then a
                    specific order of precedence is followed, which can lead to surprising
                    results. The order of precedence differs depending on whether the
                    {option}`users.mutableUsers` option is set.

                    If the option {option}`users.mutableUsers` is
                    `true`, then the order of precedence is as shown
                    below, where values on the left are overridden by values on the right:
                    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`

                    The values of these options are:
                    * users.users."root".hashedPassword: null
                    * users.users."root".hashedPasswordFile: "/09x4c5d9qvjikiv14lni976nbgm9p8briibh7xf7pj48n7721485"
                    * users.users."root".password: null
                    * users.users."root".initialHashedPassword: ""
                    * users.users."root".initialPassword: null
error:
       … while parsing derivation '/nix/store/c363hbhjag67d1a9qxc4jdqxpiynijpq-closure-info.drv'

       error: path '/1brwbcr7s8g31j7avczw6l8rk2imx9wybac58sz6vxxgjavw6dky/modprobe.conf' is not in the Nix store
```

`2.32.5`:

```
nix build --no-link -f. nixosTests.boot.uefiUsb --arg config '{ contentAddressedByDefault = true; }'
evaluation warning: The user 'root' has multiple of the options
                    `initialHashedPassword`, `hashedPassword`, `initialPassword`, `password`
                    & `hashedPasswordFile` set to a non-null value.

                    If multiple of these password options are set at the same time then a
                    specific order of precedence is followed, which can lead to surprising
                    results. The order of precedence differs depending on whether the
                    {option}`users.mutableUsers` option is set.

                    If the option {option}`users.mutableUsers` is
                    `true`, then the order of precedence is as shown
                    below, where values on the left are overridden by values on the right:
                    {option}`initialHashedPassword` -> {option}`initialPassword` -> {option}`hashedPassword` -> {option}`password` -> {option}`hashedPasswordFile`

                    The values of these options are:
                    * users.users."root".hashedPassword: null
                    * users.users."root".hashedPasswordFile: "/09x4c5d9qvjikiv14lni976nbgm9p8briibh7xf7pj48n7721485"
                    * users.users."root".password: null
                    * users.users."root".initialHashedPassword: ""
                    * users.users."root".initialPassword: null
[0/3168 built, 16/358/1480 copied (134.3/14819.9 MiB), 124.7/5988.7 MiB DL] fetching comonad-5.0.9-r1.cabal from https://cache.nixos.org
```

builds things as expected.
