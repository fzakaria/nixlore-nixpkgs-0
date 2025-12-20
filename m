From: "zax71" <zax71@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gscan2pdf
Date: Sat, 20 Dec 2025 19:06:17 +0000
Message-ID: <472749.c3678041256@nixpkgs.nixlore.dev>
In-Reply-To: <472749@nixpkgs.nixlore.dev>
References: <472749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/472749#issuecomment-3678041256
X-GitHub-Login: zax71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a similar, but different error when using that version.

Overlay
```nix
 (final: prev: {
      imagemagick = prev.imagemagick.overrideAttrs (old: {
        version = "7.1.2-8";
        src = prev.fetchFromGitHub {
          owner = "ImageMagick";
          repo = "ImageMagick";
          tag = "7.1.2-8";
          hash = "sha256-L4apUdF1VJXSVqWAyjYFG/4qDJoJ0ObmSOpd90kqXsU=";
        };
      });
    })
```
Error
```nix
warning: Git tree '/home/zax/nixos' is dirty
building the system configuration...
warning: Git tree '/home/zax/nixos' is dirty
error: Cannot build '/nix/store/ijx8qn9gy0bnvbpmrci19ka8cdwg3v38-perl5.40.0-gscan2pdf-2.13.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1ic4wpb6li079xzzrfx67d0z4pk5cdzx-perl5.40.0-gscan2pdf-2.13.5
         /nix/store/m64j78hwd9756ppxkcz74xmz7gsl8k3p-perl5.40.0-gscan2pdf-2.13.5-man
       Last 25 log lines:
       > 2025/12/20 19:04:23 Page for process B23514C6-DDD6-11F0-A03D-FEA354F3D9A5 no longer exists. Cannot unpaper.
       > t/55_process_chain_w_delete2.t ................ ok
       > t/6_PageRange.t ............................... ok
       > t/75_Bboxtree.t ............................... ok
       > t/7_Canvas.t .................................. 2/36 Gscan2pdf::Canvas::Bbox-Message: 19:04:27.268: deleted box brown at 214, 14
       > Gscan2pdf::Canvas::Bbox-Message: 19:04:27.346: deleted box quick at 92, 14
       > Gscan2pdf::Canvas::Bbox-Message: 19:04:27.346: deleted box The at 1, 14
       > Gscan2pdf::Canvas::Bbox-Message: 19:04:27.346: deleted box fox at 1, 80
       > Gscan2pdf::Canvas::Bbox-Message: 19:04:27.348: deleted box brown at 1, 159
       > t/7_Canvas.t .................................. ok
       > t/8_Config.t .................................. ok
       > t/90_MANIFEST.t ............................... skipped: Need the git repository to compare the MANIFEST.
       > t/91_critic.t ................................. skipped: Author test.  Set $ENV{TEST_AUTHOR} to a true value to run.
       > t/99_pod.t .................................... ok
       >
       > Test Summary Report
       > -------------------
       > t/1604_import_multipage_DjVu.t              (Wstat: 65280 (exited 255) Tests: 3 Failed: 1)
       >   Failed test:  3
       >   Non-zero exit status: 255
       >   Parse errors: Bad plan.  You planned 2 tests but ran 3.
       > Files=246, Tests=1192, 1094 wallclock secs ( 0.90 usr  0.27 sys + 226.83 cusr 88.24 csys = 316.24 CPU)
       > Result: FAIL
       > Failed 1/246 test programs. 1/1192 subtests failed.
       > make: *** [Makefile:941: test_dynamic] Error 255
       For full logs, run:
         nix log /nix/store/ijx8qn9gy0bnvbpmrci19ka8cdwg3v38-perl5.40.0-gscan2pdf-2.13.5.drv
error: Cannot build '/nix/store/8h5wfx15q092xim6w9hssm1ngrvmvdzz-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jf6ygcv0ka4v8lykbahkk47y5k6v2976-system-path
error: Cannot build '/nix/store/97z604i2kkq0yc8aiapw3acrs8kn9k9z-nixos-system-z-pc-25.11.20251215.c6f52eb.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/q6ryk23f5zg938jang97r981pj0vfyh6-nixos-system-z-pc-25.11.20251215.c6f52eb
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/zax/nixos#nixosConfigurations."z-pc".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
