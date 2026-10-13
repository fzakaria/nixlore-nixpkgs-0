From: "daniilrozanov" <daniilrozanov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: surge-xt
Date: Tue, 13 Oct 2026 18:51:32 +0000
Message-ID: <573720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573720
X-GitHub-Login: daniilrozanov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix-shell -p surge-xt`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/346743844

### Relevant log output
```console
[  8%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/Apicolypse.cpp.o
In file included from /build/source/libs/catch2_v3/catch2/catch_amalgamated.cpp:15:
/build/source/libs/catch2_v3/catch2/catch_amalgamated.hpp: In instantiation of 'Catch::Benchmark::Estimate<double> Catch::Benchmark::Detail::bootstrap(double, Iterator, Iterator, const sample&, Estimator&&) [with Iterator = __gnu_cxx::__normal_iterator<double*, std::vector<double> >; Estimator = double (*&)(__gnu_cxx::__normal_iterator<double*, std::vector<double> >, __gnu_cxx::__normal_iterator<double*, std::vector<double> >); sample = std::vector<double>]':
/build/source/libs/catch2_v3/catch2/catch_amalgamated.cpp:319:37:   required from here
  319 |                     return bootstrap(confidence_level, first, last, resampled, f);
      |                            ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/libs/catch2_v3/catch2/catch_amalgamated.hpp:2410:118: note: parameter passing for argument of type 'std::pair<double, double>' when C++17 is enabled changed to match C++14 in GCC 10.1
 2410 |                 std::tie(sum_squares, sum_cubes) = std::accumulate(jack.begin(), jack.end(), std::make_pair(0., 0.), [jack_mean](std::pair<double, double> sqcb, double x) -> std::pair<double, double> {
      |                                                                                                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
 2411 |                     auto d = jack_mean - x;
      |                     ~~~~~~~~~~~~~~~~~~~~~~~                                                                           
 2412 |                     auto d2 = d * d;
      |                     ~~~~~~~~~~~~~~~~                                                                                  
 2413 |                     auto d3 = d2 * d;
      |                     ~~~~~~~~~~~~~~~~~                                                                                 
 2414 |                     return { sqcb.first + d2, sqcb.second + d3 };
      |                     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                                                     
 2415 |                 });
      |                 ~                                                                                                     
[ 44%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DubCenterProc.cpp.o
[ 44%] Building CXX object src/surge-xt/CMakeFiles/surge-xt-binary.dir/juce_binarydata_surge-xt-binary/JuceLibraryCode/BinaryData146.cpp.o
[ 44%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DustBunny.cpp.o
[ 44%] Building CXX object src/surge-xt/CMakeFiles/surge-xt-binary.dir/juce_binarydata_surge-xt-binary/JuceLibraryCode/BinaryData147.cpp.o
[ 45%] Building CXX object src/surge-xt/CMakeFiles/surge-xt-binary.dir/juce_binarydata_surge-xt-binary/JuceLibraryCode/BinaryData148.cpp.o
[ 45%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/DustBunnyProc.cpp.o
[ 45%] Building CXX object src/surge-xt/CMakeFiles/surge-xt-binary.dir/juce_binarydata_surge-xt-binary/JuceLibraryCode/BinaryData149.cpp.o
[ 45%] Linking CXX static library libsurge-xt-binary.a
[ 45%] Built target surge-xt-binary
[ 45%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/FireAmp.cpp.o
[ 47%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/HardVacuum.cpp.o
In function 'balance_quick',
    inlined from 'balance' at /build/source/libs/sqlite-3.23.3/sqlite3.c:72786:16:
/build/source/libs/sqlite-3.23.3/sqlite3.c:71691:24: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
71691 |     while( ((*(pOut++) = *(pCell++))&0x80) && pCell<pStop );
      |             ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/libs/sqlite-3.23.3/sqlite3.c: In function 'balance':
/build/source/libs/sqlite-3.23.3/sqlite3.c:72721:6: note: at offset 13 into destination object 'aBalanceQuickSpace' of size 13
72721 |   u8 aBalanceQuickSpace[13];
      |      ^~~~~~~~~~~~~~~~~~
In function 'balance_quick',
    inlined from 'balance' at /build/source/libs/sqlite-3.23.3/sqlite3.c:72786:16:
/build/source/libs/sqlite-3.23.3/sqlite3.c:71691:24: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
71691 |     while( ((*(pOut++) = *(pCell++))&0x80) && pCell<pStop );
      |             ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/libs/sqlite-3.23.3/sqlite3.c: In function 'balance':
/build/source/libs/sqlite-3.23.3/sqlite3.c:72721:6: note: at offset 14 into destination object 'aBalanceQuickSpace' of size 13
72721 |   u8 aBalanceQuickSpace[13];
      |      ^~~~~~~~~~~~~~~~~~
In function 'balance_quick',
    inlined from 'balance' at /build/source/libs/sqlite-3.23.3/sqlite3.c:72786:16:
/build/source/libs/sqlite-3.23.3/sqlite3.c:71691:24: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
71691 |     while( ((*(pOut++) = *(pCell++))&0x80) && pCell<pStop );
      |             ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/libs/sqlite-3.23.3/sqlite3.c: In function 'balance':
/build/source/libs/sqlite-3.23.3/sqlite3.c:72721:6: note: at offset 15 into destination object 'aBalanceQuickSpace' of size 13
72721 |   u8 aBalanceQuickSpace[13];
      |      ^~~~~~~~~~~~~~~~~~
In function 'balance_quick',
    inlined from 'balance' at /build/source/libs/sqlite-3.23.3/sqlite3.c:72786:16:
/build/source/libs/sqlite-3.23.3/sqlite3.c:71691:24: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
71691 |     while( ((*(pOut++) = *(pCell++))&0x80) && pCell<pStop );
      |             ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/libs/sqlite-3.23.3/sqlite3.c: In function 'balance':
/build/source/libs/sqlite-3.23.3/sqlite3.c:72721:6: note: at offset 16 into destination object 'aBalanceQuickSpace' of size 13
72721 |   u8 aBalanceQuickSpace[13];
      |      ^~~~~~~~~~~~~~~~~~
In function 'balance_quick',
    inlined from 'balance' at /build/source/libs/sqlite-3.23.3/sqlite3.c:72786:16:
/build/source/libs/sqlite-3.23.3/sqlite3.c:71691:24: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
71691 |     while( ((*(pOut++) = *(pCell++))&0x80) && pCell<pStop );
      |             ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/libs/sqlite-3.23.3/sqlite3.c: In function 'balance':
/build/source/libs/sqlite-3.23.3/sqlite3.c:72721:6: note: at offset 17 into destination object 'aBalanceQuickSpace' of size 13
72721 |   u8 aBalanceQuickSpace[13];
      |      ^~~~~~~~~~~~~~~~~~
In function 'balance_quick',
    inlined from 'balance' at /build/source/libs/sqlite-3.23.3/sqlite3.c:72786:16:
/build/source/libs/sqlite-3.23.3/sqlite3.c:71691:24: error: writing 1 byte into a region of size 0 [-Werror=stringop-overflow=]
71691 |     while( ((*(pOut++) = *(pCell++))&0x80) && pCell<pStop );
      |             ~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/libs/sqlite-3.23.3/sqlite3.c: In function 'balance':
/build/source/libs/sqlite-3.23.3/sqlite3.c:72721:6: note: at offset 18 into destination object 'aBalanceQuickSpace' of size 13
72721 |   u8 aBalanceQuickSpace[13];
      |      ^~~~~~~~~~~~~~~~~~
[ 47%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/HardVacuumProc.cpp.o
[ 60%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZNotch2.cpp.o
[ 60%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZNotch2Proc.cpp.o
cc1: all warnings being treated as errors
make[2]: *** [libs/sqlite-3.23.3/CMakeFiles/sqlite.dir/build.make:79: libs/sqlite-3.23.3/CMakeFiles/sqlite.dir/sqlite3.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1707: libs/sqlite-3.23.3/CMakeFiles/sqlite.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 60%] Linking CXX static library libairwindows.a
[ 60%] Built target airwindows
make: *** [Makefile:166: all] Error 2
error: Cannot build '/nix/store/4y0zs3cq1r7py3j9lkginbm8jmh2r6p9-surge-xt-1.3.4.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/b45m7l66nz6xrlv0xay5m4lhym2nkq91-surge-xt-1.3.4
       Last 25 log lines:
       > [ 58%] Built target luajit-5.1
       > [ 58%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/VoiceOfTheStarshipProc.cpp.o
       > [ 58%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YBandpass.cpp.o
       > [ 58%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YBandpassProc.cpp.o
       > [ 58%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YHighpass.cpp.o
       > [ 58%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YHighpassProc.cpp.o
       > [ 58%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YLowpass.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YLowpassProc.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YNotch.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/YNotchProc.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZBandpass2.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZBandpass2Proc.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZHighpass2.cpp.o
       > [ 59%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZHighpass2Proc.cpp.o
       > [ 60%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZLowpass2.cpp.o
       > [ 60%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZLowpass2Proc.cpp.o
       > [ 60%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZNotch2.cpp.o
       > [ 60%] Building CXX object libs/airwindows/CMakeFiles/airwindows.dir/src/ZNotch2Proc.cpp.o
       > cc1: all warnings being treated as errors
       > make[2]: *** [libs/sqlite-3.23.3/CMakeFiles/sqlite.dir/build.make:79: libs/sqlite-3.23.3/CMakeFiles/sqlite.dir/sqlite3.c.o] Error 1
       > make[1]: *** [CMakeFiles/Makefile2:1707: libs/sqlite-3.23.3/CMakeFiles/sqlite.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > [ 60%] Linking CXX static library libairwindows.a
       > [ 60%] Built target airwindows
       > make: *** [Makefile:166: all] Error 2
       For full logs, run:
         nix log /nix/store/4y0zs3cq1r7py3j9lkginbm8jmh2r6p9-surge-xt-1.3.4.drv
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 7.1.13, NixOS, 26.11 (Zokor), 26.11.20261010.6510408`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/rhsxvv1380jmchb5p3a43d24mhlmp2ry-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/573720
