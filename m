From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: build with fts_flatcurve
Date: Thu, 30 Apr 2026 15:15:26 +0000
Message-ID: <510917.c4353708916@nixpkgs.nixlore.dev>
In-Reply-To: <510917@nixpkgs.nixlore.dev>
References: <510917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510917#issuecomment-4353708916
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm..., not sure what to think about this. Rolled back the change I made and I can reproduce the linked error, as I said before:
```
❯ jj edit ovl
Working copy  (@) now at: ovlwzvwr 6368eda6 nixpkgs-unstable?? nixpkgs-unstable@upstream | (empty) terraform-providers.cloudflare_cloudflare: 5.18.0 -> 5.19.0 (#513874)
Parent commit (@-)      : nrwuuyot c3c003de (empty) luau: 0.714 -> 0.718 (#508254)
Parent commit (@-)      : tzputpzp daf90ebb terraform-providers.cloudflare_cloudflare: 5.18.0 -> 5.19.0
Added 0 files, modified 1 files, removed 0 files
❯ nix build .#dovecot
warning: Git tree '/Users/louis/dev/projects/by-topic/nixos/nixpkgs' is dirty
error: builder for '/nix/store/v5vwh18hpv4q3mj9lr7g3xfjc4hbh973-dovecot-2.4.3.drv' failed with exit code 2;
       last 25 log lines:
       >   "_mail_search_args_unref", referenced from:
       >       _cmd_fts_flatcurve_mailbox_deinit in doveadm-fts-flatcurve.o
       >   "_mailbox_free", referenced from:
       >       _cmd_fts_flatcurve_mailbox_run in doveadm-fts-flatcurve.o
       >   "_mailbox_get_metadata", referenced from:
       >       _cmd_fts_flatcurve_mailbox_run in doveadm-fts-flatcurve.o
       > ld: symbol(s) not found for architecture arm64
       > clang: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[4]: *** [Makefile:697: libdoveadm_fts_flatcurve_plugin.la] Fehler 1
       > make[4]: *** Es wird auf noch nicht beendete Prozesse gewartet …
       > fts-backend-flatcurve-xapian.cc:678:4: warning: format specifies type 'unsigned long' but the argument has type 'uint64_t' (aka 'unsigned long long') [-Wformat]
       >   677 |                         FLATCURVE_XAPIAN_DB_CURRENT_PREFIX "%lu",
       >       |                                                             ~~~
       >       |                                                             %llu
       >   678 |                         i_microseconds());
       >       |                         ^~~~~~~~~~~~~~~~
       > 1 warning generated.
       > make[4]: Verzeichnis „/nix/var/nix/b/4jlp89xc90wm90fc2p0s4n5wf6/source/src/plugins/fts-flatcurve“ wird verlassen
       > make[3]: *** [Makefile:555: all-recursive] Fehler 1
       > make[3]: Verzeichnis „/nix/var/nix/b/4jlp89xc90wm90fc2p0s4n5wf6/source/src/plugins“ wird verlassen
       > make[2]: *** [Makefile:612: all-recursive] Fehler 1
       > make[2]: Verzeichnis „/nix/var/nix/b/4jlp89xc90wm90fc2p0s4n5wf6/source/src“ wird verlassen
       > make[1]: *** [Makefile:742: all-recursive] Fehler 1
       > make[1]: Verzeichnis „/nix/var/nix/b/4jlp89xc90wm90fc2p0s4n5wf6/source“ wird verlassen
       > make: *** [Makefile:584: all] Fehler 2
       For full logs, run:
              nix log /nix/store/v5vwh18hpv4q3mj9lr7g3xfjc4hbh973-dovecot-2.4.3.drv
```
