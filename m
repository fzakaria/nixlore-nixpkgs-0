From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cloudfoundry-cli: added cli plugin support
Date: Sat, 28 Nov 2026 07:32:31 +0000
Message-ID: <573214.r6096535091@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214#pullrequestreview-6096535091
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
johnrtitor@darwin01 ~ % nix build "github:nixos/nixpkgs/refs/pull/573214/merge#cloudfoundry-cli.tests.with-plugins" --impure --print-out-paths
error: Cannot build '/nix/store/17yrpmh2bpfi2rk9sajwv6fn7w3alik0-cloudfoundry-cli-plugin-multiapps-3.11.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/icjwilfb1zzhklapi42gnwb8nvipkcbd-cloudfoundry-cli-plugin-multiapps-3.11.1
       Last 25 log lines:
       > Building subPackage ./clients/mtaclient_v2/operations
       > Building subPackage ./clients/restclient
       > Building subPackage ./clients/restclient/fakes
       > Building subPackage ./clients/restclient/operations
       > Building subPackage ./commands
       > Building subPackage ./commands/fakes
       > Building subPackage ./commands/retrier
       > Building subPackage ./configuration
       > Building subPackage ./configuration/properties
       > Building subPackage ./log
       > Building subPackage ./secure_parameters
       > Building subPackage ./testutil
       > Building subPackage ./ui
       > Building subPackage ./util
       > Building subPackage ./util/fakes
       > Running phase: checkPhase
       > panic: crypto: RegisterHash of unknown hash function
       >
       > goroutine 1 [running]:
       > crypto.RegisterHash(...)
       >   /nix/store/qrmxnhas12vyy551rv07zcwi6w91jykx-go-1.27.4/share/go/src/crypto/crypto.go:158
       > github.com/SermoDigital/jose/crypto.init.0()
       >    /nix/var/nix/builds/nix-8501-1632187237/source/vendor/github.com/SermoDigital/jose/crypto/none.go:11 +0x30
       > FAIL github.com/cloudfoundry-incubator/multiapps-cli-plugin/clients  0.198s
       > FAIL
       For full logs, run:
         nix log /nix/store/17yrpmh2bpfi2rk9sajwv6fn7w3alik0-cloudfoundry-cli-plugin-multiapps-3.11.1.drv
error: Cannot build '/nix/store/c9l4dyp7v91vpyihcq18x8vx3idxha85-cloudfoundry-cli-plugin-home.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/qi2r9z0ip8yic0ws8ycp2ma9na65hgqx-cloudfoundry-cli-plugin-home
error: Cannot build '/nix/store/84yfskhryqgn15w65mx20w9di0qsbi8l-cloudfoundry-cli-with-plugins-8.19.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/p87qk2b7ypjary5zw9hw8bcwzhmyhnxf-cloudfoundry-cli-with-plugins-8.19.1
error: Cannot build '/nix/store/g03jjp160dn6n3rgqw11d5d5z9yvs2xm-cloudfoundry-cli-with-plugins-test.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/zgc5jjfjhwji4rdymsi35pbq09fj6fl0-cloudfoundry-cli-with-plugins-test

```

Test fails on darwin.
