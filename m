From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Qt 6.10.1
Date: Mon, 24 Nov 2025 00:47:07 +0000
Message-ID: <464361.c3568591264@nixpkgs.nixlore.dev>
In-Reply-To: <464361@nixpkgs.nixlore.dev>
References: <464361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464361#issuecomment-3568591264
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that a qt6 package is broken by changes betweeen a98f368960a921d4fdc048e3a2401d12739bc1f9 and 7fd9583d8c174ecc7ac0094bed29bde80135c876 https://github.com/mio-19/nurpkgs/blob/60da280b328bdbe6a2f7a4a854136cfe7a529d06/default.nix#L205-L220 nix build .#musescore-adazem009
```

error: Cannot build '/nix/store/8430p148p3f107ng1p12hi7lbjbdvzmx-musescore-4.4.0-piano_keyboard_playing_notes.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/clw12sk6hkvp8fkihsdnvlifb3wvk87p-musescore-4.4.0-piano_keyboard_playing_notes
       Last 25 log lines:
       > 
       > -- Configuring done (2.7s)
       > CMake Error:
       >   Running
       >
       >    '/nix/store/nib1r4k4cqph7zjjnbfc1d6cbg11qr76-ninja-1.13.1/bin/ninja' '-C' '/build/source/build' '-t' 'recompact'
       >
       >   failed with:
       >
       >    ninja: error: build.ninja:2406: bad $-escape (literal $ must be written as $$)
       >     FLAGS = -O2 -std=gnu++17   $<$<AND:$<STREQUAL:$<TARGET_PROPERTY:TYPE>,...
       >                                ^ near here
       >
       >
       > 
       > -- Generating done (0.4s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >     MUE_COMPILE_USE_SYSTEM_HARFBUZZ
       >
       > 
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
         nix log /nix/store/8430p148p3f107ng1p12hi7lbjbdvzmx-musescore-4.4.0-piano_keyboard_playing_notes.drv
```
