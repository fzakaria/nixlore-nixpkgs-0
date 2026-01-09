From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] six-sines: init at 1.1.0
Date: Fri, 09 Jan 2026 12:51:38 +0000
Message-ID: <478389.c3728789405@nixpkgs.nixlore.dev>
In-Reply-To: <478389@nixpkgs.nixlore.dev>
References: <478389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478389#issuecomment-3728789405
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build for me:

```
-> Fetching eval results from GitHub actions
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs b089681c63edd633e81203345cf2fbfe9a589052:refs/nixpkgs-review/0
remote: Enumerating objects: 29, done.
remote: Counting objects: 100% (18/18), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 29 (delta 12), reused 9 (delta 9), pack-reused 11 (from 2)
Unpacking objects: 100% (29/29), 36.22 KiB | 1.72 MiB/s, done.
From https://github.com/NixOS/nixpkgs
 + e0d8bb65e08c...b089681c63ed b089681c63edd633e81203345cf2fbfe9a589052 -> refs/nixpkgs-review/0  (forced update)
$ git worktree add /home/bart/.cache/nixpkgs-review/pr-478389/nixpkgs b089681c63edd633e81203345cf2fbfe9a589052
Preparing worktree (detached HEAD b089681c63ed)
Updating files: 100% (50584/50584), done.
HEAD is now at b089681c63ed Merge d87efa66762a86586271188c796c72a3f90ba764 into 43c123c2ccc2f4e7d99ec47dda5d14c73d2ae8d1
$ nom build --file /nix/store/d61z39b7bh0mbqqfsd0nwd7hchfblka6-nixpkgs-review-3.6.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/bart/.cache/nixpkgs-review/pr-478389/nixpkgs nixpkgs-overlays=/tmp/tmpk6vw0dzx' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/bart/.cache/nixpkgs-review/pr-478389/nixpkgs --argstr nixpkgs-config-path /tmp/tmp6gcxuak0.nix --argstr attrs-path /home/bart/.cache/nixpkgs-review/pr-478389/attrs.nix
these 5 derivations will be built:
  /nix/store/8af0sfv14jl3p215ms3glja5jzj1bdb7-six-sines.desktop.drv
  /nix/store/hk0wdf69yly7clb4fy6bhnxawrcadbra-source.drv
  /nix/store/rg08waphrzhl7qnwsxrwq5m91lr3sk1f-source.drv
  /nix/store/sd5v33v7cm15c07qvzfbp27jqbpn1wks-six-sines-1.1.0.drv
  /nix/store/lhdfm20m8996p4d2crhp18aqh5b04cb1-review-shell.drv
these 3 paths will be fetched (2.29 MiB download, 5.08 MiB unpacked):
  /nix/store/427sg2h7vwbd5nimm7w59692vysnq24g-python3.13-icnsutil-1.1.0
  /nix/store/0a6s6wvmb4amj2l8gh2dy5v2hwvfn98c-source
  /nix/store/3kimnk7cpmqsbibnf421n4jdj599l6dq-source
copying path '/nix/store/3kimnk7cpmqsbibnf421n4jdj599l6dq-source' from 'https://cache.nixos.org'
copying path '/nix/store/0a6s6wvmb4amj2l8gh2dy5v2hwvfn98c-source' from 'https://cache.nixos.org'
copying path '/nix/store/427sg2h7vwbd5nimm7w59692vysnq24g-python3.13-icnsutil-1.1.0' from 'https://cache.nixos.org'
six-sines.desktop> building '/nix/store/8af0sfv14jl3p215ms3glja5jzj1bdb7-six-sines.desktop.drv' on 'ssh://nixBuild@builder'
source> building '/nix/store/hk0wdf69yly7clb4fy6bhnxawrcadbra-source.drv' on 'ssh://nixBuild@builder'
source> building '/nix/store/rg08waphrzhl7qnwsxrwq5m91lr3sk1f-source.drv' on 'ssh://nixBuild@builder'
copying 0 paths
copying 1 paths
copying path '/nix/store/w1xxd55ks5sk8s56d0nsswfc5dc461zm-six-sines.desktop' from 'ssh://nixBuild@builder'
copying 0 paths
source> structuredAttrs is enabled
source> exporting https://github.com/steinbergmedia/vst3sdk.git (rev refs/tags/v3.8.0_build_66) into /nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source
source> Initialized empty Git repository in /nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/.git/
copying 0 paths
source> structuredAttrs is enabled
source> remote: Enumerating objects: 8, done.
source> remote: Counting objects: 100% (8/8), done.
source> remote: Compressing objects: 100% (8/8), done.
source> exporting https://github.com/baconpaul/six-sines.git (rev refs/tags/v1.1.0) into /nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source
source> remote: Total 8 (delta 0), reused 4 (delta 0), pack-reused 0 (from 0)
source> Initialized empty Git repository in /nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/.git/
source> Unpacking objects: 100% (8/8), 318.38 KiB | 5.22 MiB/s, done.
source> From https://github.com/steinbergmedia/vst3sdk
source>  * tag               v3.8.0_build_66 -> FETCH_HEAD
source> Switched to a new branch 'fetchgit'
source> refer to FETCH_HEAD as its original name refs/tags/v3.8.0_build_66
source> Submodule 'base' (https://github.com/steinbergmedia/vst3_base) registered for path 'base'
source> Submodule 'cmake' (https://github.com/steinbergmedia/vst3_cmake) registered for path 'cmake'
source> Submodule 'doc' (https://github.com/steinbergmedia/vst3_doc) registered for path 'doc'
source> Submodule 'pluginterfaces' (https://github.com/steinbergmedia/vst3_pluginterfaces) registered for path 'pluginterfaces'
source> Submodule 'public.sdk' (https://github.com/steinbergmedia/vst3_public_sdk) registered for path 'public.sdk'
source> Submodule 'tutorials' (https://github.com/steinbergmedia/vst3_tutorials) registered for path 'tutorials'
source> Submodule 'vstgui4' (https://github.com/steinbergmedia/vstgui) registered for path 'vstgui4'
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/base'...
source> remote: Enumerating objects: 268, done.
source> remote: Counting objects: 100% (268/268), done.
source> remote: Compressing objects: 100% (132/132), done.
source> remote: Enumerating objects: 34, done.
source> remote: Counting objects: 100% (34/34), done.
source> remote: Compressing objects: 100% (34/34), done.
source> remote: Total 34 (delta 3), reused 7 (delta 0), pack-reused 0 (from 0)
source> Receiving objects: 100% (34/34), 71.93 KiB | 2.77 MiB/s, done.
source> Resolving deltas: 100% (3/3), done.
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/cmake'...
source> remote: Enumerating objects: 37, done.
source> remote: Counting objects: 100% (37/37), done.
source> remote: Compressing objects: 100% (35/35), done.
source> remote: Total 37 (delta 3), reused 14 (delta 1), pack-reused 0 (from 0)
source> Receiving objects: 100% (37/37), 266.11 KiB | 5.32 MiB/s, done.
source> Resolving deltas: 100% (3/3), done.
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/tutorials'...
source> remote: Enumerating objects: 44, done.
source> remote: Counting objects: 100% (44/44), done.
source> remote: Compressing objects: 100% (33/33), done.
source> remote: Total 44 (delta 13), reused 31 (delta 9), pack-reused 0 (from 0)
source> Receiving objects: 100% (44/44), 53.73 KiB | 2.15 MiB/s, done.
source> Resolving deltas: 100% (13/13), done.
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/doc'...
source> remote: Enumerating objects: 7459, done.
source> remote: Counting objects: 100% (7459/7459), done.
source> remote: Total 268 (delta 165), reused 196 (delta 131), pack-reused 0 (from 0)
source> Receiving objects: 100% (268/268), 4.33 MiB | 6.31 MiB/s, done.
source> Resolving deltas: 100% (165/165), done.
source> From https://github.com/baconpaul/six-sines
source>  * tag               v1.1.0     -> FETCH_HEAD
source> Switched to a new branch 'fetchgit'
source> Submodule 'libs/JUCE' (https://github.com/juce-framework/JUCE.git) registered for path 'libs/JUCE'
source> Submodule 'libs/MTS-ESP' (https://github.com/ODDSound/MTS-ESP) registered for path 'libs/MTS-ESP'
source> Submodule 'libs/clap-libs/clap' (https://github.com/free-audio/clap.git) registered for path 'libs/clap-libs/clap'
source> Submodule 'libs/clap-libs/clap-helpers' (https://github.com/free-audio/clap-helpers.git) registered for path 'libs/clap-libs/clap-helpers'
source> Submodule 'libs/clap-libs/clap-wrapper' (https://github.com/free-audio/clap-wrapper.git) registered for path 'libs/clap-libs/clap-wrapper'
source> Submodule 'libs/fmt' (https://github.com/fmtlib/fmt.git) registered for path 'libs/fmt'
source> Submodule 'libs/libsamplerate' (https://github.com/libsndfile/libsamplerate.git) registered for path 'libs/libsamplerate'
source> Submodule 'libs/simde' (https://github.com/simd-everywhere/simde) registered for path 'libs/simde'
source> Submodule 'libs/sst/sst-basic-blocks' (https://github.com/surge-synthesizer/sst-basic-blocks.git) registered for path 'libs/sst/sst-basic-blocks'
source> Submodule 'libs/sst/sst-clap-helpers' (https://github.com/surge-synthesizer/sst-clap-helpers.git) registered for path 'libs/sst/sst-clap-helpers'
source> Submodule 'libs/sst/sst-cpputils' (https://github.com/surge-synthesizer/sst-cpputils) registered for path 'libs/sst/sst-cpputils'
source> Submodule 'libs/sst/sst-jucegui' (https://github.com/surge-synthesizer/sst-jucegui.git) registered for path 'libs/sst/sst-jucegui'
source> Submodule 'libs/sst/sst-plugininfra' (https://github.com/surge-synthesizer/sst-plugininfra) registered for path 'libs/sst/sst-plugininfra'
source> Submodule 'libs/sst/sst-voicemanager' (https://github.com/surge-synthesizer/sst-voicemanager.git) registered for path 'libs/sst/sst-voicemanager'
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/JUCE'...
source> remote: Compressing objects: 100% (4524/4524), done.
source> remote: Enumerating objects: 273682, done.
source> remote: Counting objects: 100% (37/37), done.
source> remote: Compressing objects: 100% (18/18), done.
source> remote: Total 7459 (delta 3829), reused 5267 (delta 2423), pack-reused 0 (from 0)
source> Receiving objects: 100% (7459/7459), 33.70 MiB | 3.18 MiB/s, done.
source> Resolving deltas: 100% (3829/3829), done.
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/pluginterfaces'...
source> remote: Enumerating objects: 73, done.
source> remote: Counting objects: 100% (73/73), done.
source> remote: Compressing objects: 100% (72/72), done.
source> remote: Total 73 (delta 15), reused 9 (delta 0), pack-reused 0 (from 0)
source> Receiving objects: 100% (73/73), 136.88 KiB | 4.42 MiB/s, done.
source> Resolving deltas: 100% (15/15), done.
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/public.sdk'...
source> remote: Enumerating objects: 978, done.
source> remote: Counting objects: 100% (978/978), done.
source> remote: Compressing objects: 100% (625/625), done.
source> remote: Total 978 (delta 449), reused 620 (delta 329), pack-reused 0 (from 0)
source> Receiving objects: 100% (978/978), 12.00 MiB | 9.78 MiB/s, done.
source> Resolving deltas: 100% (449/449), done.
source> Cloning into '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source/vstgui4'...
source> remote: Enumerating objects: 1250, done.
source> remote: Counting objects: 100% (1250/1250), done.
source> remote: Compressing objects: 100% (1080/1080), done.
source> remote: Total 1250 (delta 283), reused 726 (delta 155), pack-reused 0 (from 0)
source> Receiving objects: 100% (1250/1250), 3.97 MiB | 3.02 MiB/s, done.
source> Resolving deltas: 100% (283/283), done.
source> Submodule path 'base': checked out '3d2e82f8e6bff59c1d8b7a27491a29c2286b5206'
source> Submodule path 'cmake': checked out 'de6e54eeaaab35b7145f5c32c279b5e892146e04'
source> Submodule path 'doc': checked out '6d4737c9e70750056e731d88d49aa06eefc8a1a4'
source> Submodule path 'pluginterfaces': checked out '31d6eeba6daaa3e2a8bfbe3e7a90ca0b7fbfbc1c'
source> Submodule path 'public.sdk': checked out 'a3911a4615dabbfdfd9d181ee26b05c70c289a95'
source> Submodule path 'tutorials': checked out '33b73dfbb87f3fde3bce8c0a10cae934dc66ad34'
source> remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
source> remote: Enumerating objects: 109, done.
source> remote: Counting objects: 100% (109/109), done.
source> remote: Compressing objects: 100% (53/53), done.
source> remote: Total 55 (delta 50), reused 5 (delta 1), pack-reused 0 (from 0)
source> Unpacking objects: 100% (55/55), 5.41 KiB | 178.00 KiB/s, done.
source> From https://github.com/steinbergmedia/vstgui
source>  * branch            76823bdbe286e4bdb9f79ab8986af5ce7202336c -> FETCH_HEAD
source> Submodule path 'vstgui4': checked out '76823bdbe286e4bdb9f79ab8986af5ce7202336c'
source> removing `.git'...
source> remote: Total 273682 (delta 26), reused 19 (delta 19), pack-reused 273645 (from 2)
source> Receiving objects: 100% (273682/273682), 269.48 MiB | 8.99 MiB/s, done.
copying 1 paths
copying path '/nix/store/mfhq0608gm1bzrm63fkmzwlmp98r1xzv-source' from 'ssh://nixBuild@builder'
source> Resolving deltas: 100% (215947/215947), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-clap-helpers'...
source> remote: Enumerating objects: 232, done.
source> remote: Counting objects: 100% (21/21), done.
source> remote: Compressing objects: 100% (10/10), done.
source> remote: Total 232 (delta 8), reused 13 (delta 5), pack-reused 211 (from 1)
source> Receiving objects: 100% (232/232), 56.81 KiB | 796.00 KiB/s, done.
source> Resolving deltas: 100% (86/86), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-cpputils'...
source> remote: Enumerating objects: 285, done.
source> remote: Counting objects: 100% (96/96), done.
source> remote: Compressing objects: 100% (41/41), done.
source> remote: Total 285 (delta 64), reused 63 (delta 47), pack-reused 189 (from 1)
source> Receiving objects: 100% (285/285), 231.58 KiB | 1.01 MiB/s, done.
source> Resolving deltas: 100% (119/119), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/clap-libs/clap-helpers'...
source> remote: Enumerating objects: 2101, done.
source> remote: Counting objects: 100% (630/630), done.
source> remote: Compressing objects: 100% (127/127), done.
source> remote: Total 2101 (delta 530), reused 506 (delta 494), pack-reused 1471 (from 2)
source> Receiving objects: 100% (2101/2101), 359.91 KiB | 1.15 MiB/s, done.
source> Resolving deltas: 100% (1112/1112), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-voicemanager'...
source> remote: Enumerating objects: 460, done.
source> remote: Counting objects: 100% (154/154), done.
source> remote: Compressing objects: 100% (60/60), done.
source> remote: Total 460 (delta 113), reused 105 (delta 80), pack-reused 306 (from 1)
source> Receiving objects: 100% (460/460), 661.05 KiB | 1.21 MiB/s, done.
source> Resolving deltas: 100% (210/210), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-jucegui'...
source> remote: Enumerating objects: 3591, done.
source> remote: Counting objects: 100% (208/208), done.
source> remote: Compressing objects: 100% (64/64), done.
source> remote: Total 3591 (delta 137), reused 149 (delta 114), pack-reused 3383 (from 1)
source> Receiving objects: 100% (3591/3591), 728.47 KiB | 1.24 MiB/s, done.
source> Resolving deltas: 100% (1931/1931), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-basic-blocks'...
source> remote: Enumerating objects: 2214, done.
source> remote: Counting objects: 100% (381/381), done.
source> remote: Compressing objects: 100% (59/59), done.
source> remote: Total 2214 (delta 342), reused 325 (delta 315), pack-reused 1833 (from 3)
source> Receiving objects: 100% (2214/2214), 837.18 KiB | 996.00 KiB/s, done.
source> Resolving deltas: 100% (1085/1085), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/clap-libs/clap-wrapper'...
source> remote: Enumerating objects: 2463, done.
source> remote: Counting objects: 100% (582/582), done.
source> remote: Compressing objects: 100% (206/206), done.
source> remote: Total 2463 (delta 478), reused 376 (delta 376), pack-reused 1881 (from 2)
source> Receiving objects: 100% (2463/2463), 990.45 KiB | 961.00 KiB/s, done.
source> Resolving deltas: 100% (1696/1696), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/clap-libs/clap'...
source> remote: Enumerating objects: 10858, done.
source> remote: Counting objects: 100% (1318/1318), done.
source> remote: Compressing objects: 100% (235/235), done.
source> remote: Total 10858 (delta 1208), reused 1090 (delta 1079), pack-reused 9540 (from 2)
source> Receiving objects: 100% (10858/10858), 5.35 MiB | 1.24 MiB/s, done.
source> Resolving deltas: 100% (6992/6992), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-plugininfra'...
source> remote: Enumerating objects: 720, done.
source> remote: Counting objects: 100% (250/250), done.
source> remote: Compressing objects: 100% (140/140), done.
source> remote: Total 720 (delta 137), reused 169 (delta 101), pack-reused 470 (from 1)
source> Receiving objects: 100% (720/720), 8.89 MiB | 1.83 MiB/s, done.
source> Resolving deltas: 100% (343/343), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/MTS-ESP'...
source> remote: Enumerating objects: 505, done.
source> remote: Counting objects: 100% (134/134), done.
source> remote: Compressing objects: 100% (91/91), done.
source> remote: Total 505 (delta 46), reused 110 (delta 33), pack-reused 371 (from 1)
source> Receiving objects: 100% (505/505), 5.38 MiB | 1.08 MiB/s, done.
source> Resolving deltas: 100% (195/195), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/fmt'...
source> remote: Enumerating objects: 40739, done.
source> remote: Counting objects: 100% (26/26), done.
source> remote: Compressing objects: 100% (20/20), done.
source> remote: Total 40739 (delta 13), reused 6 (delta 6), pack-reused 40713 (from 3)
source> Receiving objects: 100% (40739/40739), 16.88 MiB | 2.40 MiB/s, done.
source> Resolving deltas: 100% (27446/27446), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/libsamplerate'...
source> remote: Enumerating objects: 3458, done.
source> remote: Counting objects: 100% (139/139), done.
source> remote: Compressing objects: 100% (62/62), done.
source> remote: Total 3458 (delta 96), reused 78 (delta 77), pack-reused 3319 (from 3)
source> Receiving objects: 100% (3458/3458), 19.11 MiB | 2.38 MiB/s, done.
source> Resolving deltas: 100% (2304/2304), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/simde'...
source> remote: Enumerating objects: 26171, done.
source> remote: Counting objects: 100% (221/221), done.
source> remote: Compressing objects: 100% (107/107), done.
source> remote: Total 26171 (delta 155), reused 117 (delta 114), pack-reused 25950 (from 2)
source> Receiving objects: 100% (26171/26171), 34.04 MiB | 2.33 MiB/s, done.
source> Resolving deltas: 100% (20491/20491), done.
source> Submodule path 'libs/JUCE': checked out '51a8a6d7aeae7326956d747737ccf1575e61e209'
source> Submodule path 'libs/MTS-ESP': checked out '2d7c013ebf4a076c35811e62293e8f819d053a91'
source> Submodule path 'libs/clap-libs/clap': checked out '27f20f81dec40b930d79ef429fd35dcc2d45db5b'
source> Submodule path 'libs/clap-libs/clap-helpers': checked out 'a3823b5fd91c39d93734877ca6a7da4dbdc2a4c0'
source> Submodule path 'libs/clap-libs/clap-wrapper': checked out 'a610e1a0821d54f2c64d1f13fd737ba2ccf314ab'
source> Submodule path 'libs/fmt': checked out '47a66c5eccc0cce71ad81b4a681a2032d86ca951'
source> Submodule path 'libs/libsamplerate': checked out '4858fb016550d677de2356486bcceda5aed85a72'
source> Submodule path 'libs/simde': checked out '60a3a24462d5c074f669ed8b39c85f5b1128108f'
source> Submodule 'munit' (https://github.com/nemequ/munit.git) registered for path 'libs/simde/test/munit'
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/simde/test/munit'...
source> remote: Enumerating objects: 615, done.
source> remote: Total 615 (delta 0), reused 0 (delta 0), pack-reused 615 (from 1)
source> Receiving objects: 100% (615/615), 245.72 KiB | 5.85 MiB/s, done.
source> Resolving deltas: 100% (401/401), done.
source> Submodule path 'libs/simde/test/munit': checked out 'da8f73412998e4f1adf1100dc187533a51af77fd'
source> Submodule path 'libs/sst/sst-basic-blocks': checked out '47ae21113ed06024c234044e98ad8534e7b130fc'
source> Submodule path 'libs/sst/sst-clap-helpers': checked out '22f8e06c35dd334342385eb824e6b1a863f48fa3'
source> Submodule path 'libs/sst/sst-cpputils': checked out '1b8e2c5f78d33e4f61ac3448e800941a28593d2c'
source> Submodule path 'libs/sst/sst-jucegui': checked out '6db614a4ec9e41a7f6fe00738f978f8d85d45b1e'
source> Submodule path 'libs/sst/sst-plugininfra': checked out '9c85e2e137bbadbe88b0662d0b0be9650c26140d'
source> Submodule 'libs/filesystem/filesystem' (https://github.com/gulrak/filesystem.git) registered for path 'libs/sst/sst-plugininfra/libs/filesystem/ghc-filesystem'
source> Submodule 'libs/miniz' (https://github.com/richgel999/miniz) registered for path 'libs/sst/sst-plugininfra/libs/miniz'
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-plugininfra/libs/filesystem/ghc-filesystem'...
source> remote: Enumerating objects: 2979, done.
source> remote: Counting objects: 100% (640/640), done.
source> remote: Compressing objects: 100% (136/136), done.
source> remote: Total 2979 (delta 513), reused 531 (delta 489), pack-reused 2339 (from 2)
source> Receiving objects: 100% (2979/2979), 985.83 KiB | 10.71 MiB/s, done.
source> Resolving deltas: 100% (1862/1862), done.
source> Cloning into '/nix/store/6bz6kkzvrrc60sj9lps0j0q01wxbvls6-source/libs/sst/sst-plugininfra/libs/miniz'...
source> remote: Enumerating objects: 1326, done.
source> remote: Counting objects: 100% (489/489), done.
source> remote: Compressing objects: 100% (168/168), done.
source> remote: Total 1326 (delta 390), reused 323 (delta 320), pack-reused 837 (from 2)
source> Receiving objects: 100% (1326/1326), 1.13 MiB | 5.67 MiB/s, done.
source> Resolving deltas: 100% (805/805), done.
source> Submodule path 'libs/sst/sst-plugininfra/libs/filesystem/ghc-filesystem': checked out '614bbe87b80435d87ab8791564370e0c1d13627d'
source> Submodule path 'libs/sst/sst-plugininfra/libs/miniz': checked out '16413c213de38e703d883006193734e8b1178d5d'
source> Submodule path 'libs/sst/sst-voicemanager': checked out '488bd2fe9d3827cf08b1215436c07557e938f1a7'
source> Enumerating objects: 268, done.
source> Counting objects: 100% (268/268), done.
source> Compressing objects: 100% (263/263), done.
source> Writing objects: 100% (268/268), done.
source> Total 268 (delta 166), reused 102 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 268, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/179-deprecation-warning-cmp0091 (was e4a0ab4).
source> Deleted remote-tracking branch origin/erikd/travis-test (was c5f5516).
source> Deleted remote-tracking branch origin/gh-pages (was c6bc4ae).
source> Deleted remote-tracking branch origin/master (was 2ccde95).
source> Deleted remote-tracking branch origin/release-0.2.2 (was d8cfac9).
source> Deleted remote-tracking branch origin/topic/divide-not-shift (was 0e7b430).
source> Deleted remote-tracking branch origin/topic/fix-warnings (was 22ddfe7).
source> Enumerating objects: 3444, done.
source> Counting objects: 100% (3444/3444), done.
source> Compressing objects: 100% (3431/3431), done.
source> Writing objects: 100% (3444/3444), done.
source> Total 3444 (delta 2566), reused 725 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 3444, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 29ffcc2).
source> Deleted remote-tracking branch origin/next (was 3e2c1a5).
source> Deleted tag '1.2.3' (was 309d1da)
source> Deleted tag '1.2.4' (was 00113aa)
source> Deleted tag '1.2.5' (was 0b84cc2)
source> Deleted tag '1.2.6' (was 69a6925)
source> Deleted tag '1.2.7' (was 29ffcc2)
source> Enumerating objects: 10851, done.
source> Counting objects: 100% (10851/10851), done.
source> Compressing objects: 100% (9634/9634), done.
source> Writing objects: 100% (10851/10851), done.
source> Total 10851 (delta 6954), reused 3550 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 10851, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was a61bcdf).
source> Deleted remote-tracking branch origin/next (was a61bcdf).
source> Deleted remote-tracking branch origin/noexcept (was 4dc94a9).
source> Enumerating objects: 2095, done.
source> Counting objects: 100% (2095/2095), done.
source> Compressing objects: 100% (1524/1524), done.
source> Writing objects: 100% (2095/2095), done.
source> Total 2095 (delta 1108), reused 938 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 2095, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 62bf4f1).
source> Deleted remote-tracking branch origin/next (was a92f67f).
source> Deleted tag 'v0.12.1' (was c59fe7e)
source> Deleted tag 'v0.13.0' (was 62bf4f1)
source> Enumerating objects: 2411, done.
source> Counting objects: 100% (2411/2411), done.
source> Compressing objects: 100% (2342/2342), done.
source> Writing objects: 100% (2411/2411), done.
source> Total 2411 (delta 1719), reused 588 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 2411, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 707ed8a).
source> Deleted tag 'libMTS-v1.03' (was 0ae8ed7)
source> Enumerating objects: 504, done.
source> Counting objects: 100% (504/504), done.
source> Compressing objects: 100% (473/473), done.
source> Writing objects: 100% (504/504), done.
source> Total 504 (delta 202), reused 276 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 504, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/ci/appveyor/Win32 (was 1b0dd7b6).
source> Deleted remote-tracking branch origin/ci/appveyor/msvc2022 (was f0259f74).
source> Deleted remote-tracking branch origin/ci/appveyor/msvc2022_try_again (was 22ba4c8f).
source> Deleted remote-tracking branch origin/ci/appveyor/msvc_2022_regression_testing (was 2aa278be).
source> Deleted remote-tracking branch origin/ci/azure/2204_upgrade (was ed4d130a).
source> Deleted remote-tracking branch origin/ci/azure/ubuntu24 (was d2bc6295).
source> Deleted remote-tracking branch origin/ci/azure/ubuntu24.04 (was bdb9925d).
source> Deleted remote-tracking branch origin/ci/circleci/arm64_native_aliases (was f4a0bf8e).
source> Deleted remote-tracking branch origin/ci/circleci/ccache (was 5337839c).
source> Deleted remote-tracking branch origin/ci/circleci/i686 (was b6a255d9).
source> Deleted remote-tracking branch origin/ci/circleci/verbose_ccache (was 551fe404).
source> Deleted remote-tracking branch origin/ci/gha/xop (was c0842c06).
source> Deleted remote-tracking branch origin/ci/ghactions/clang-14-arm/cpuinfo (was d8fe6b0c).
source> Deleted remote-tracking branch origin/ci/ghactions/clang-s390x (was 99996a29).
source> Deleted remote-tracking branch origin/ci/ghactions/clang19_clang20 (was f6fe71b0).
source> Deleted remote-tracking branch origin/ci/ghactions/qemu-gcc-14 (was 372e6ab8).
source> Deleted remote-tracking branch origin/ci/ghactions/s390x-clang-21 (was b4e64360).
source> Deleted remote-tracking branch origin/ci/ghactions/test-loongarch-clang-float16 (was fcf282f6).
source> Deleted remote-tracking branch origin/ci/packit/rpm-builds (was 46428787).
source> Deleted remote-tracking branch origin/ci/travis (was e971f85c).
source> Deleted remote-tracking branch origin/emscripten-14643 (was 4fb65cce).
source> Deleted remote-tracking branch origin/emscripten-unreachable (was d3743164).
source> Deleted remote-tracking branch origin/master (was 5b7267ad).
source> Deleted remote-tracking branch origin/mr-c-patch-1 (was b581c6d1).
source> Deleted remote-tracking branch origin/travis/jobs (was 5b7c0840).
source> Deleted remote-tracking branch origin/travis/s390x (was ab3ae73a).
source> Deleted remote-tracking branch origin/wip/739 (was 89ac2ddf).
source> Deleted remote-tracking branch origin/wip/e2k (was 2beaadf9).
source> Deleted remote-tracking branch origin/wip/msa (was 80476a6e).
source> Deleted remote-tracking branch origin/wip/neon-types (was 1090a631).
source> Deleted tag 'v0.8.4-rc1' (was fb20a063)
source> Deleted tag 'v0.8.4-rc2' (was 0efee69e)
source> Enumerating objects: 25785, done.
source> Counting objects: 100% (25785/25785), done.
source> Compressing objects: 100% (25383/25383), done.
source> Writing objects: 100% (25785/25785), done.
source> Total 25785 (delta 20132), reused 4646 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 25785, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/master (was fbbdf14).
source> Deleted remote-tracking branch origin/staging (was fbbdf14).
source> Deleted remote-tracking branch origin/wip/appveyor (was 129f2a7).
source> Deleted remote-tracking branch origin/wip/msvc-old (was a2d3787).
source> Deleted remote-tracking branch origin/wip/psnip-clock (was 72edc3a).
source> Enumerating objects: 598, done.
source> Counting objects: 100% (598/598), done.
source> Compressing objects: 100% (592/592), done.
source> Writing objects: 100% (598/598), done.
source> Total 598 (delta 389), reused 195 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 598, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was c8c771f).
source> Deleted tag 'last_cpp17' (was 4627738)
source> Enumerating objects: 720, done.
source> Counting objects: 100% (720/720), done.
source> Compressing objects: 100% (649/649), done.
source> Writing objects: 100% (720/720), done.
source> Total 720 (delta 354), reused 333 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 720, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/circleci-project-setup (was 79bdc8e).
source> Deleted remote-tracking branch origin/dev-msys2-workflow (was f539086).
source> Deleted remote-tracking branch origin/dev-workflow-upgrade (was b44136d).
source> Deleted remote-tracking branch origin/development-v1.1 (was b6d1407).
source> Deleted remote-tracking branch origin/feature-010-fwd-impl (was ec2bc5a).
source> Deleted remote-tracking branch origin/feature-104-posix-iterator-performance (was 264445e).
source> Deleted remote-tracking branch origin/feature-107-status-error-handling-on-link-targets (was 8d45dc4).
source> Deleted remote-tracking branch origin/feature-111-further-directory-iteration-optimization (was 1037c02).
source> Deleted remote-tracking branch origin/feature-114-macos-version-detection-fail (was 6dc4ece).
source> Deleted remote-tracking branch origin/feature-116-better-support-for-systems-without-dirent-d_type (was 19d0c63).
source> Deleted remote-tracking branch origin/feature-119-support-u8-u16-u32-literals (was 37442cc).
source> Deleted remote-tracking branch origin/feature-121-remove-handling-of-read-only-entires (was 9c6ff20).
source> Deleted remote-tracking branch origin/feature-122-recursive-iterator-follows-dead-symlinks (was 873a55a).
source> Deleted remote-tracking branch origin/feature-124-mapped-volumes-wrongly-handled-as-symlinks (was cf4e05d).
source> Deleted remote-tracking branch origin/feature-125-windows-create_directories-long-filenames (was 15e814e).
source> Deleted remote-tracking branch origin/feature-130-shared-library-support (was 270d687).
source> Deleted remote-tracking branch origin/feature-142-dirent-on-solaris (was 7a53650).
source> Deleted remote-tracking branch origin/feature-146-added-EINTR-handling (was f3033c2).
source> Deleted remote-tracking branch origin/feature-156-posix-issue-stem-filename-extension (was efc077f).
source> Deleted remote-tracking branch origin/feature-166-extension-on-double-point (was e5ae1bd).
source> Deleted remote-tracking branch origin/feature-21-strerror_r (was 8e824ce).
source> Deleted remote-tracking branch origin/feature-27-mingw-preferred_separator (was aabbf8f).
source> Deleted remote-tracking branch origin/feature-36-warnings-xcode-11 (was c1a2fb5).
source> Deleted remote-tracking branch origin/feature-38-getprocaddress-warnings (was 73da6e1).
source> Deleted remote-tracking branch origin/feature-63-windows-clang-issues (was fdcb3ce).
source> Deleted remote-tracking branch origin/feature-68-experimental-emscripten-support (was f6e886f).
source> Deleted remote-tracking branch origin/feature-70-path-comparison (was 2fe7242).
source> Deleted remote-tracking branch origin/feature-72-allocator-rebind-centos-7 (was 993a6be).
source> Deleted remote-tracking branch origin/feature-73-performance-optimization (was b96e1e7).
source> Deleted remote-tracking branch origin/feature-75-windows-path-namespaces (was b3f9635).
source> Deleted remote-tracking branch origin/feature-79-constexpr-bitmask-ops (was 10e0da4).
source> Deleted remote-tracking branch origin/feature-80-visual-studio-2013 (was b9fecd1).
source> Deleted remote-tracking branch origin/feature-81-string-view-support (was 0962f46).
source> Deleted remote-tracking branch origin/feature-88-parent_path-performance (was 6bf13c0).
source> Deleted remote-tracking branch origin/feature-89-file_status-equal-op (was 05f0aa8).
source> Deleted remote-tracking branch origin/feature-90-native-format-backend (was fdf5bb0).
source> Deleted remote-tracking branch origin/feature-91-cmake-option-fix (was 4e0a591).
source> Deleted remote-tracking branch origin/feature-95-msvc-warning-syntax (was 2298e68).
source> Deleted remote-tracking branch origin/feature-97-test-hard-link-count (was 31ea91b).
source> Deleted remote-tracking branch origin/feature-cpp20-support (was 56c5875).
source> Deleted remote-tracking branch origin/feature-cpp20-support-wip (was 4040da5).
source> Deleted remote-tracking branch origin/feature-mingw-support (was 742d51b).
source> Deleted remote-tracking branch origin/feature-test-coverage (was 9cc8cbf).
source> Deleted remote-tracking branch origin/feature-windows-wstring-support (was 8522069).
source> Deleted remote-tracking branch origin/github-workflow-setup (was 2bef80e).
source> Deleted remote-tracking branch origin/master (was 0e72911).
source> Deleted remote-tracking branch origin/std-consistency-tests (was a4cce92).
source> Deleted tag 'v1.5.12' (was cd6805e)
source> Deleted tag 'v1.5.14' (was 8a2edd6)
source> Enumerating objects: 2606, done.
source> Counting objects: 100% (2606/2606), done.
source> Compressing objects: 100% (2336/2336), done.
source> Writing objects: 100% (2606/2606), done.
source> Total 2606 (delta 1616), reused 933 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 2606, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/master (was 174573d).
source> Deleted remote-tracking branch origin/wiki (was 7909323).
source> Deleted tag '3.1.0' (was 174573d)
source> Enumerating objects: 1321, done.
source> Counting objects: 100% (1321/1321), done.
source> Compressing objects: 100% (1305/1305), done.
source> Writing objects: 100% (1321/1321), done.
source> Total 1321 (delta 833), reused 458 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 1321, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 9de83b1).
source> Deleted tag 'last_cpp_17' (was efb1ce1)
source> Enumerating objects: 285, done.
source> Counting objects: 100% (285/285), done.
source> Compressing objects: 100% (235/235), done.
source> Writing objects: 100% (285/285), done.
source> Total 285 (delta 124), reused 146 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 285, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 7a46900).
source> Deleted tag 'last_cpp17' (was 4bdde3b)
source> Enumerating objects: 232, done.
source> Counting objects: 100% (232/232), done.
source> Compressing objects: 100% (165/165), done.
source> Writing objects: 100% (232/232), done.
source> Total 232 (delta 89), reused 135 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 232, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 61231eb).
source> Enumerating objects: 460, done.
source> Counting objects: 100% (460/460), done.
source> Compressing objects: 100% (341/341), done.
source> Writing objects: 100% (460/460), done.
source> Total 460 (delta 219), reused 219 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 460, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was 5880852).
source> Deleted tag 'last_cpp17' (was 328e315)
source> Enumerating objects: 3591, done.
source> Counting objects: 100% (3591/3591), done.
source> Compressing objects: 100% (2776/2776), done.
source> Writing objects: 100% (3591/3591), done.
source> Total 3591 (delta 1970), reused 1492 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 3591, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/main (was f669659).
source> Deleted tag 'last_cpp_17' (was 1f2ce90)
source> Enumerating objects: 2214, done.
source> Counting objects: 100% (2214/2214), done.
source> Compressing objects: 100% (1616/1616), done.
source> Writing objects: 100% (2214/2214), done.
source> Total 2214 (delta 1163), reused 998 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 2214, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/10.x (was e69e5f97).
source> Deleted remote-tracking branch origin/4.x (was 8f5e0765).
source> Deleted remote-tracking branch origin/master (was 0e078f6e).
source> Deleted remote-tracking branch origin/text (was 48f76dbb).
source> Deleted tag '11.1.0' (was 0e8aad96)
source> Deleted tag '11.1.1' (was e3ddede6)
source> Deleted tag '11.1.2' (was 8303d140)
source> Deleted tag '11.1.3' (was 9cf9f38e)
source> Deleted tag '11.1.4' (was 12391371)
source> Deleted tag '11.2.0' (was 40626af8)
source> Deleted tag '12.0.0' (was e424e3f2)
source> Deleted tag '12.1.0' (was 407c905e)
source> Enumerating objects: 40592, done.
source> Counting objects: 100% (40592/40592), done.
source> Compressing objects: 100% (37175/37175), done.
source> Writing objects: 100% (40592/40592), done.
source> Total 40592 (delta 27650), reused 12181 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 40592, done.
source> Nothing new to pack.
source> Deleted remote-tracking branch origin/develop (was bc7339fe07).
source> Deleted remote-tracking branch origin/master (was 29396c22c9).
source> Deleted remote-tracking branch origin/midi2 (was c480091dc4).
source> Deleted tag '8.0.10' (was 3af3ce009f)
source> Deleted tag '8.0.11' (was c352e24890)
source> Deleted tag '8.0.12' (was 29396c22c9)
source> Deleted tag '8.0.7' (was 10a589619b)
source> Deleted tag '8.0.8' (was d6181bde38)
source> Deleted tag '8.0.9' (was f72bad64d2)
source> Enumerating objects: 272036, done.
source> Counting objects: 100% (272036/272036), done.
source> Compressing objects: 100% (263806/263806), done.
source> Writing objects: 100% (272036/272036), done.
source> Total 272036 (delta 218845), reused 42410 (delta 0), pack-reused 0 (from 0)
source> Enumerating objects: 272036, done.
source> Nothing new to pack.
```
