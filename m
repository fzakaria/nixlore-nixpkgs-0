From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Tue, 08 Dec 2026 12:59:13 +0000
Message-ID: <599003.c7517702069@nixpkgs.nixlore.dev>
In-Reply-To: <599003@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#issuecomment-7517702069
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t really understand why a test fails for `python314Packages.imageio` on aarch64-darwin :

  Failure log for imageio
```
2026-12-08T01:34:02.3816430Z python3.14-imageio> =================================== FAILURES ===================================
2026-12-08T01:34:02.3917070Z python3.14-imageio> ___________________________ test_process_termination ___________________________
2026-12-08T01:34:02.4017750Z python3.14-imageio> 
2026-12-08T01:34:02.4118630Z python3.14-imageio> test_images = PosixPath('/nix/build/nix-3239-3731769007/source/.test_images')
2026-12-08T01:34:02.4219220Z python3.14-imageio> 
2026-12-08T01:34:02.4233690Z python3.14-imageio>     @pytest.mark.skipif(IS_PYPY, reason="This test is flakey on Pypy.")
2026-12-08T01:34:02.4234490Z python3.14-imageio>     def test_process_termination(test_images):
2026-12-08T01:34:02.4344190Z python3.14-imageio>         pids0 = get_ffmpeg_pids()
2026-12-08T01:34:02.4445860Z python3.14-imageio>         r1 = iio.get_reader(test_images / "cockatoo.mp4")
2026-12-08T01:34:02.4546980Z python3.14-imageio>         r2 = iio.get_reader(test_images / "cockatoo.mp4")
2026-12-08T01:34:02.4647910Z python3.14-imageio>     
2026-12-08T01:34:02.4749170Z python3.14-imageio> >       assert len(get_ffmpeg_pids().difference(pids0)) == 2
2026-12-08T01:34:02.4850180Z python3.14-imageio> E       assert 3 == 2
2026-12-08T01:34:02.4946110Z python3.14-imageio> E        +  where 3 = len({29361, 29363, 29365})
2026-12-08T01:34:02.5047730Z python3.14-imageio> E        +    where {29361, 29363, 29365} = <built-in method difference of set object at 0x11040f300>({29360})
2026-12-08T01:34:02.5148980Z python3.14-imageio> E        +      where <built-in method difference of set object at 0x11040f300> = {29361, 29363, 29365}.difference
2026-12-08T01:34:02.5250010Z python3.14-imageio> E        +        where {29361, 29363, 29365} = get_ffmpeg_pids()
2026-12-08T01:34:02.5276120Z python3.14-imageio> 
2026-12-08T01:34:02.5276800Z python3.14-imageio> tests/test_ffmpeg.py:570: AssertionError
2026-12-08T01:34:02.5277580Z python3.14-imageio> =============================== warnings summary ===============================
2026-12-08T01:34:02.5278090Z python3.14-imageio> tests/test_core.py::test_imopen_extension_malformatted[.jpg]
2026-12-08T01:34:02.5278930Z python3.14-imageio>   /nix/build/nix-3239-3731769007/source/imageio/core/request.py:270: DeprecationWarning: The usage of `format_hint` is deprecated and will be removed in ImageIO v3. Use `extension` instead.
2026-12-08T01:34:02.5280270Z python3.14-imageio>     warnings.warn(
2026-12-08T01:34:02.5280560Z python3.14-imageio> 
2026-12-08T01:34:02.5281050Z python3.14-imageio> tests/test_spe.py::test_metadata
2026-12-08T01:34:02.5281750Z python3.14-imageio>   /nix/build/nix-3239-3731769007/source/imageio/plugins/spe.py:915: UserWarning: Failed to decode "sw_version" metadata string. Check `char_encoding` parameter.
2026-12-08T01:34:02.5282330Z python3.14-imageio>     warnings.warn(
2026-12-08T01:34:02.5282500Z python3.14-imageio> 
2026-12-08T01:34:02.5282770Z python3.14-imageio> tests/test_spe.py::test_metadata
2026-12-08T01:34:02.5283700Z python3.14-imageio>   /nix/build/nix-3239-3731769007/source/imageio/plugins/spe.py:343: UserWarning: Failed to decode SDT-control metadata field `sequence_type`: 'INVA'
2026-12-08T01:34:02.5284410Z python3.14-imageio>     warnings.warn(
2026-12-08T01:34:02.5284700Z python3.14-imageio> 
2026-12-08T01:34:02.5284990Z python3.14-imageio> tests/test_spe.py::test_metadata
2026-12-08T01:34:02.5285750Z python3.14-imageio>   /nix/build/nix-3239-3731769007/source/imageio/plugins/spe.py:424: UserWarning: Failed to decode SDT-control laser modulation script. Bad char_encoding?
2026-12-08T01:34:02.5286280Z python3.14-imageio>     warnings.warn(
2026-12-08T01:34:02.5286590Z python3.14-imageio> 
2026-12-08T01:34:02.5286940Z python3.14-imageio> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
2026-12-08T01:34:02.5287540Z python3.14-imageio> =========================== short test summary info ============================
2026-12-08T01:34:02.5288150Z python3.14-imageio> FAILED tests/test_ffmpeg.py::test_process_termination - assert 3 == 2
2026-12-08T01:34:02.5288650Z python3.14-imageio> = 1 failed, 311 passed, 5 skipped, 19 deselected, 6 xfailed, 4 warnings in 95.63s (0:01:35) =
```
`imageio` does not have build failures [on hydra](https://hydra.nixos.org/job/nixpkgs/staging-next/python314Packages.imageio.aarch64-darwin)
