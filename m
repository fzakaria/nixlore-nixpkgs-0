From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Sun, 09 Aug 2026 13:02:20 +0000
Message-ID: <550776.c5231655372@nixpkgs.nixlore.dev>
In-Reply-To: <550776@nixpkgs.nixlore.dev>
References: <550776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550776#issuecomment-5231655372
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on `x86_64-linux` and `aarch64-darwin`

Switched from `fetchFromGitHub` to `fetchurl` to fetch the full release, fixing the following build error:

`x86_64-linux`:
```
error: Cannot build '/nix/store/4nfw31gspigrx7jw119qim4f0ddcfwhn-ayugram-desktop-unwrapped-7.0.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/rb0436mmrpc4rcvjbcag7dm69w1g7n94-ayugram-desktop-unwrapped-7.0.9
       Last 25 log lines:
       >  1413 |                                         resultText = tr::ayu_CreationDateUserEarlier(
       >       |                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1422:58: error: 'ayu_CreationDateSelfEarlier' is not a member of 'tr'
       >  1422 |                                         resultText = tr::ayu_CreationDateSelfEarlier(
       >       |                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1431:58: error: 'ayu_CreationDateUserLater' is not a member of 'tr'
       >  1431 |                                         resultText = tr::ayu_CreationDateUserLater(
       >       |                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1440:58: error: 'ayu_CreationDateSelfLater' is not a member of 'tr'
       >  1440 |                                         resultText = tr::ayu_CreationDateSelfLater(
       >       |                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp: In function 'void getChannelJoinOrCreateDate(gsl::not_null<ChannelData*>, Fn<void(TextWithEntities)>)':
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1485:30: error: 'ayu_JoinDateChat' is not a member of 'tr'
       >  1485 |                 result = tr::ayu_JoinDateChat(
       >       |                              ^~~~~~~~~~~~~~~~
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1495:30: error: 'ayu_CreationDateChat' is not a member of 'tr'
       >  1495 |                 result = tr::ayu_CreationDateChat(
       >       |                              ^~~~~~~~~~~~~~~~~~~~
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp: In function 'void getChatCreateDate(gsl::not_null<ChatData*>, Fn<void(TextWithEntities)>)':
       > /build/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1515:30: error: 'ayu_CreationDateChat' is not a member of 'tr'
       >  1515 |                 result = tr::ayu_CreationDateChat(
       >       |                              ^~~~~~~~~~~~~~~~~~~~
       > [1678/2676] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/ayu/ui/settings/ayu_builder.cpp.o
       > [1679/2676] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/ayu/ayu_settings.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/4nfw31gspigrx7jw119qim4f0ddcfwhn-ayugram-desktop-unwrapped-7.0.9.drv
```
`aarch64-darwin`:
```
error: Cannot build '/nix/store/im4f6g4rmvmvzmw6lnrx21k5g690viis-ayugram-desktop-unwrapped-7.0.9.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/80wq251pnfv7hm4bq35g7nm9la8wsrir-ayugram-desktop-unwrapped-7.0.9
       Last 25 log lines:
       >       |                                                      ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1413:23: error: no member named 'ayu_CreationDateUserEarlier' in namespace 'tr'
       >  1413 |                                         resultText = tr::ayu_CreationDateUserEarlier(
       >       |                                                      ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1422:23: error: no member named 'ayu_CreationDateSelfEarlier' in namespace 'tr'
       >  1422 |                                         resultText = tr::ayu_CreationDateSelfEarlier(
       >       |                                                      ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1431:23: error: no member named 'ayu_CreationDateUserLater' in namespace 'tr'
       >  1431 |                                         resultText = tr::ayu_CreationDateUserLater(
       >       |                                                      ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1440:23: error: no member named 'ayu_CreationDateSelfLater' in namespace 'tr'
       >  1440 |                                         resultText = tr::ayu_CreationDateSelfLater(
       >       |                                                      ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1485:16: error: no member named 'ayu_JoinDateChat' in namespace 'tr'
       >  1485 |                 result = tr::ayu_JoinDateChat(
       >       |                          ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1495:16: error: no member named 'ayu_CreationDateChat' in namespace 'tr'
       >  1495 |                 result = tr::ayu_CreationDateChat(
       >       |                          ~~~~^
       > /nix/var/nix/builds/nix-55348-1098949848/source/Telegram/SourceFiles/ayu/utils/telegram_helpers.cpp:1515:16: error: no member named 'ayu_CreationDateChat' in namespace 'tr'
       >  1515 |                 result = tr::ayu_CreationDateChat(
       >       |                          ~~~~^
       > 16 errors generated.
       > [1526/2522] Building CXX object Telegram/CMakeFiles/Telegram.dir/SourceFiles/ayu/ayu_settings.cpp.o
       > ninja: build stopped: subcommand failed.
       For full logs, run:
         nix log /nix/store/im4f6g4rmvmvzmw6lnrx21k5g690viis-ayugram-desktop-unwrapped-7.0.9.drv
```
