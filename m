From: "erdosxx" <erdosxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: droidcam-obs
Date: Fri, 14 Nov 2025 00:02:29 +0000
Message-ID: <461403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461403
X-GitHub-Login: erdosxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

I got the following error to build.

error: Cannot build '/nix/store/8lm02wy10g72pqr8inkj3g6vk8mc1wx6-droidcam-obs-2.4.1.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/8i3878adhf2m7hhd1lhm4a7jiyk53c15-droidcam-obs-2.4.1
       Last 25 log lines:
       > build flags: SHELL=/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash ALLOW_STATIC=no JPEG_DIR=/nix/store/3a9jsjnfmpd6v29n3dx6zkpnyz1dnh1b-libjpeg-turbo-3.1.2-dev JPEG_LIB=/nix/store/c0al1b5mzwp9hf5p6aqjrpykg9y14jif-libjpeg-turbo-3.1.2/lib IMOBILEDEV_DIR=/nix/store/d4b5srbycvc44ahag4hw799brd3nd034-libimobiledevice-1.4.0-dev IMOBILEDEV_DIR=/nix/store/8783mjwn8zc0dgzq17lh21z9pgblf9qm-libimobiledevice-1.4.0 LIBOBS_INCLUDES=/nix/store/0ka83bq965nf9imm5hym5kfm3vkjbq4q-obs-studio-32.0.1/include/obs FFMPEG_INCLUDES=/nix/store/9vvpv85389bz1fk6wzpr3v841kr6ch6p-ffmpeg-8.0-lib LIBUSBMUXD=libusbmuxd-2.0 LIBIMOBILEDEV=libimobiledevice-1.0
       > g++ -std=c++17 -Wall -fPIC -Isrc/ -I/nix/store/3a9jsjnfmpd6v29n3dx6zkpnyz1dnh1b-libjpeg-turbo-3.1.2-dev/include -I/nix/store/946sklm26wljbn81hlnhqydyqi182hg2-libusbmuxd-2.1.1/include -I/nix/store/d4b5srbycvc44ahag4hw799brd3nd034-libimobiledevice-1.4.0-dev/include -I/nix/store/b8irhd7gzr5bh0d2bzqrz68v87cf96f4-libplist-2.7.0-dev/include -I/nix/store/0ka83bq965nf9imm5hym5kfm3vkjbq4q-obs-studio-32.0.1/include/obs -I/nix/store/9vvpv85389bz1fk6wzpr3v841kr6ch6p-ffmpeg-8.0-lib  -lturbojpeg -lusbmuxd-2.0 -limobiledevice-1.0 -lplist-2.0 -lobs -shared src/device_discovery.cc src/ffmpeg_decode.cc src/mdns_discovery.cc src/mjpeg_decode.cc src/net.cc src/plugin.cc src/proxy.cc src/source.cc src/sys/unix/cmd.cc src/sys/unix/util.cc  -o build/droidcam-obs.so
       > src/ffmpeg_decode.cc: In member function 'int FFMpegDecoder::init(uint8_t*, AVCodecID, bool)':
       > src/ffmpeg_decode.cc:123:36: error: 'FF_PROFILE_AAC_LOW' was not declared in this scope; did you mean 'AV_PROFILE_AAC_LOW'?
       >   123 |                 decoder->profile = FF_PROFILE_AAC_LOW;
       >       |                                    ^~~~~~~~~~~~~~~~~~
       >       |                                    AV_PROFILE_AAC_LOW
       > src/mdns_discovery.cc: In function 'int query_callback(int, const sockaddr*, size_t, mdns_entry_type_t, uint16_t, uint16_t, uint16_t, uint32_t, const void*, size_t, size_t, size_t, size_t, size_t, void*)':
       > src/mdns_discovery.cc:106:32: warning: 'in_addr' may be used uninitialized [-Wmaybe-uninitialized]
       >   106 |     fromaddrstr.str = inet_ntop(from->sa_family, in_addr, addrbuffer, (socklen_t)addrlen);
       >       |                       ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > src/mdns_discovery.cc:89:11: note: 'in_addr' was declared here
       >    89 |     void *in_addr;
       >       |           ^~~~~~~
       > src/source.cc: In function 'int basic_http(socket_t, char*, size_t, const char*, size_t)':
       > src/source.cc:659:14: warning: comparison of integer expressions of different signedness: 'int' and 'const size_t' {aka 'const long unsigned int'} [-Wsign-compare]
       >   659 |     while (i < maxlen) {
       >       |            ~~^~~~~~~~
       > src/source.cc:680:19: warning: comparison of integer expressions of different signedness: 'int' and 'const size_t' {aka 'const long unsigned int'} [-Wsign-compare]
       >   680 |     for (i = 0; i < maxlen; i++) {
       >       |                 ~~^~~~~~~~
       > src/source.cc: In function 'void settings_migration(obs_data_t*, droidcam_obs_source*)':
       > src/source.cc:844:58: warning: comparison of integer expressions of different signedness: 'int' and 'long unsigned int' [-Wsign-compare]
       >   844 |     if (video_resolution_int > 0 && video_resolution_int < ARRAY_LEN(Resolutions)) {
       > make: *** [Makefile:51: build/droidcam-obs.so] Error 1
       For full logs, run:
         nix log /nix/store/8lm02wy10g72pqr8inkj3g6vk8mc1wx6-droidcam-obs-2.4.1.drv

### Can Hydra reproduce this build failure?

Hydra failed to build the package.

### Link to Hydra build job

https://hydra.nixos.org/build/313191700/nixlog/1

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q2nf0w1rh6kgpm5hrdqbkgr15x4ph2fh-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/qsydfxm1vq6q9jac2kq3r8kn0xdmsldf-bash-5.3p3/bin/bash ALLOW_STATIC=no JPEG_DIR=/nix/sto>
g++ -std=c++17 -Wall -fPIC -Isrc/ -I/nix/store/3a9jsjnfmpd6v29n3dx6zkpnyz1dnh1b-libjpeg-turbo-3.1.2-dev/include -I/n>
src/ffmpeg_decode.cc: In member function 'int FFMpegDecoder::init(uint8_t*, AVCodecID, bool)':
src/ffmpeg_decode.cc:123:36: error: 'FF_PROFILE_AAC_LOW' was not declared in this scope; did you mean 'AV_PROFILE_AA>
  123 |                 decoder->profile = FF_PROFILE_AAC_LOW;
      |                                    ^~~~~~~~~~~~~~~~~~
      |                                    AV_PROFILE_AAC_LOW
src/mdns_discovery.cc: In function 'int query_callback(int, const sockaddr*, size_t, mdns_entry_type_t, uint16_t, ui>
src/mdns_discovery.cc:106:32: warning: 'in_addr' may be used uninitialized [-Wmaybe-uninitialized]
  106 |     fromaddrstr.str = inet_ntop(from->sa_family, in_addr, addrbuffer, (socklen_t)addrlen);
      |                       ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mdns_discovery.cc:89:11: note: 'in_addr' was declared here
   89 |     void *in_addr;
      |           ^~~~~~~
src/source.cc: In function 'int basic_http(socket_t, char*, size_t, const char*, size_t)':
src/source.cc:659:14: warning: comparison of integer expressions of different signedness: 'int' and 'const size_t' {>
  659 |     while (i < maxlen) {
      |            ~~^~~~~~~~
src/source.cc:680:19: warning: comparison of integer expressions of different signedness: 'int' and 'const size_t' {>
  680 |     for (i = 0; i < maxlen; i++) {
      |                 ~~^~~~~~~~
src/source.cc: In function 'void settings_migration(obs_data_t*, droidcam_obs_source*)':
src/source.cc:844:58: warning: comparison of integer expressions of different signedness: 'int' and 'long unsigned i>
  844 |     if (video_resolution_int > 0 && video_resolution_int < ARRAY_LEN(Resolutions)) {
make: *** [Makefile:51: build/droidcam-obs.so] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251110.e1ce86c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/6dlljh9mzv3zswkjjw0k5rwikfxn9c6m-source`

### Notify maintainers

@NotAShelf

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/461403
