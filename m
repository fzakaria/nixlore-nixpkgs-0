From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: flashrom (aarch64-linux)
Date: Sat, 05 Sep 2026 15:34:46 +0000
Message-ID: <558302.c5552862912@nixpkgs.nixlore.dev>
In-Reply-To: <558302@nixpkgs.nixlore.dev>
References: <558302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558302#issuecomment-5552862912
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build issue but it's AI generated so I won't upstream since this might not be the correct fix. I wanted it inline so had to use `lib.concatStringsSep` for the white space line.

```nix
nixpkgs.overlays = [
    (_: prev: {
        flashrom = prev.flashrom.overrideAttrs (old: {
            patches = (old.patches or [ ]) ++ [
                # tests/chip.c: setup_bad_chip() stores a pointer to a stack-local
                # `mock_chip` into flashctx->chip; it dangles once the helper
                # returns, corrupting later stack allocations and causing spurious
                # test failures on aarch64-linux.
                (prev.writeText "flashrom-fix-dangling-chip-bad-pointer.patch" (
                    prev.lib.concatStringsSep "\n" [
                        "--- a/tests/chip.c"
                        "+++ b/tests/chip.c"
                        "@@ -781,7 +781,8 @@ static void setup_bad_chip(struct flashrom_flashctx *flashctx)"
                        " \tg_test_write_injector = NULL;"
                        " \tg_test_read_injector = NULL;"
                        " \tg_test_erase_injector[0] = NULL;"
                        " "
                        "-\tstruct flashchip mock_chip = chip_bad;"
                        "+\tstatic struct flashchip mock_chip;"
                        "+\tmock_chip = chip_bad;"
                        " \tconst char *param = \"\"; /* Default values for all params. */"
                        " "
                        " \tsetup_chip(flashctx, &mock_chip, param, NULL);"
                        ""
                    ]
                ))
            ];
        });
    })
];
```
