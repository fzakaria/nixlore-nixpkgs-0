From: "eureka-cpu" <eureka-cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cmdliner: 1.1.0 -> 2.1.0
Date: Tue, 27 Jan 2026 23:28:17 +0000
Message-ID: <484414.c3808100431@nixpkgs.nixlore.dev>
In-Reply-To: <484414@nixpkgs.nixlore.dev>
References: <484414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484414#issuecomment-3808100431
X-GitHub-Login: eureka-cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, `nixpkgs-review` finished. 

```
--------- Impacted packages on 'x86_64-linux' ---------
4 packages added:
ocamlPackages.cmdliner_1_3 (init at 1.3.0) ocamlPackages_latest.cmdliner_1_3 (init at 1.3.0) ocamlPackages_latest.cmdliner_2_1 (init at 2.1.0) ocamlPackages.cmdliner_2_1 (init at 2.1.0)

3 packages updated:
abella haxe prooftree
```

`haxe` seems to fail on staging even without these changes, due to a failure in `neko`.

```sh
eureka@critter-tank: ~/Code/nixpkgs staging
$ nix build .\#legacyPackages.x86_64-linux.neko                                                                                                   [15:22:49]
error: builder for '/nix/store/qrsr8q5302y10a9apqnmh100mk3mjds6-dbus-1.16.2.drv' failed with exit code 1;
       last 25 log lines:
       > Program yelp-build skipped: feature ducktype_docs disabled
       > Program qhelpgenerator qhelpgenerator-qt5 skipped: feature qt_help disabled
       > Run-time dependency threads found: YES
       > Header "pthread.h" has symbol "CLOCK_MONOTONIC" : YES
       > Header "pthread.h" has symbol "pthread_condattr_setclock" : YES
       > Header "time.h" has symbol "clock_getres" : YES
       > Found pkg-config: YES (/nix/store/ll21vgnryx3x1d4xya2hqfc8za5pm32b-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
       > Run-time dependency expat found: YES 2.7.3
       > Checking for function "XML_SetHashSalt" with dependency expat: YES
       > Dependency libselinux skipped: feature selinux disabled
       > Run-time dependency libapparmor found: YES 4.1.3
       > Has header "sys/inotify.h" : YES
       > Has header "sys/epoll.h" : YES
       > Checking for function "epoll_create1" : YES
       > Run-time dependency libsystemd found: YES 258
       > Program systemctl found: YES
       > Run-time dependency systemd found: YES 258
       > Library audit found: YES
       > Checking for function "audit_log_user_avc_message" with dependency -laudit: YES
       > Library cap-ng found: NO
       > Checking for function "capng_clear" with dependency -lcap-ng: NO
       >
       > meson.build:556:8: ERROR: Problem encountered: libaudit support requested but not found
       >
       > A full log can be found at /build/dbus-1.16.2/build/meson-logs/meson-log.txt
       For full logs, run:
         nix log /nix/store/qrsr8q5302y10a9apqnmh100mk3mjds6-dbus-1.16.2.drv
error: 1 dependencies of derivation '/nix/store/fiqm0h4qshph8qv2ah1zmnxw08d4s2hi-at-spi2-core-2.58.3.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-xvfb-21.1.21.drv-0/build": Directory not empty
error (ignored): error: cannot unlink "/tmp/nix-build-git-minimal-2.52.0.drv-1/build/git-2.52.0/t": Directory not empty
error (ignored): error: cannot unlink "/tmp/nix-build-gnutls-3.8.11.drv-0/build/gnutls-3.8.11": Directory not empty
error: 1 dependencies of derivation '/nix/store/ikkzfr29qab7wvzz1zx0cibykhh2f0xv-gtk+3-3.24.51.drv' failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-git-2.52.0.drv-1/build/git-2.52.0/t": Directory not empty
error (ignored): error: cannot unlink "/tmp/nix-build-linux-pam-1.7.1.drv-0/build": Directory not empty
error: 1 dependencies of derivation '/nix/store/ygd9hwq8nnifkl4lw6x0nlkd3n099xdj-neko-2.4.1.drv' failed to build
FAIL
```
