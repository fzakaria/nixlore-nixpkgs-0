From: "mserajnik" <mserajnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_latest.tuxedo-drivers: build failure
Date: Fri, 23 Oct 2026 09:58:04 +0000
Message-ID: <576266.c6362318752@nixpkgs.nixlore.dev>
In-Reply-To: <576266@nixpkgs.nixlore.dev>
References: <576266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6362318752
X-GitHub-Login: mserajnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

__Edit__: The fan table revert in the override below is not the right workaround, and my conclusion about a targeted fix for a nixpkgs update is incorrect too. See [here](https://github.com/NixOS/nixpkgs/issues/576266#issuecomment-6363071889).

---

@fxthiry You just commented while I was writing this comment, I found the cause:

> I am debugging this further at the moment and there is definitely a bug in tuxedo-drivers 4.25.0 that seems unrelated to 7.3, since I can reproduce it under 7.2.10 too. It causes `PROCHOT` and thus throttles the CPU. Will update once I know the exact cause.

I found the cause of the throttling: tuxedo-drivers commit [95e30d5](https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/commit/95e30d57b3fe65334708e7900d9240740aa2d836), first released in 4.22.0. It makes `uw_init_fan` write `0x01` instead of `0x00` as the base speed of the fan tables, and on my InfinityBook Pro AMD Gen10 the embedded controller then asserts `PROCHOT` under load. The kernel version does not matter here; 4.25.0 causes the same problem on 7.2.10 as it does on 7.3. I bisected it and updated the upstream issue with the details: https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/work_items/405#note_4075024268

`uw_init_fan` only runs when software controls the fans, such as tailord or TUXEDO Control Center, and only on boards with "universal EC fan control". The commit was specifically meant for the InfinityBook Pro Gen9 AMD, where reverting it probably brings back the fan burst it works around. So if upstream has not fixed it by then, a nixpkgs update to 4.25.0 should contain a targeted fix, not a revert (for example, one that applies the workaround only to the Gen9 AMD).

This is my full override for nixos-unstable (02c087f), which runs without problems on 7.3 now, including under load:

```nix
nixpkgs.overlays = [
  (final: prev: {
    linuxPackages_latest = prev.linuxPackages_latest.extend (
      kfinal: kprev: {
        tuxedo-drivers = kprev.tuxedo-drivers.overrideAttrs (old: {
          version = "4.25.0";
          src = final.fetchFromGitLab {
            group = "tuxedocomputers";
            owner = "development/packages";
            repo = "tuxedo-drivers";
            rev = "v4.25.0";
            hash = "sha256-AER+JPl3lem1OFV51VdOZAnr3Uy1BFSpEJNrE+shYis=";
          };
          postPatch = (old.postPatch or "") + ''
            substituteInPlace Makefile --replace-fail ' $(MAKEFLAGS)' ""
            substituteInPlace src/uniwill_keyboard.h \
              --replace-fail 'addr_cpu_custom_fan_table_fan_speed, 0x01, 3)' 'addr_cpu_custom_fan_table_fan_speed, 0x00, 3)' \
              --replace-fail 'addr_gpu_custom_fan_table_fan_speed, 0x01, 3)' 'addr_gpu_custom_fan_table_fan_speed, 0x00, 3)'
          '';
          makeFlags = old.makeFlags ++ [ "DEPMOD=true" ];
          postInstall = builtins.replaceStrings [ "usr/lib/udev" ] [ "files/usr/lib/udev" ] old.postInstall;
        });
        yt6801 = kprev.yt6801.overrideAttrs (old: {
          makeFlags = kfinal.kernelModuleMakeFlags ++ old.makeFlags ++ [ "DEPMOD=true" ];
        });
      }
    );
  })
];
```

- The second `substituteInPlace` reverts the fan table values from [95e30d5](https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/commit/95e30d57b3fe65334708e7900d9240740aa2d836). This should obviously only be used if the throttling happens on the hardware used.
- `DEPMOD=true` is for #576406.
- The yt6801 part is only needed if that module is in use, which nixos-hardware adds for the InfinityBook Pro 14 Gen9 and Gen10 and the Pro 15 Gen10. It fixes the missing `.ko.cer` from #575192, and it can go once #577453 is merged (and available in the channel used).
