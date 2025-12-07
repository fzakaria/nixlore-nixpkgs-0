From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Sun, 07 Dec 2025 22:45:31 +0000
Message-ID: <468755.c3623666246@nixpkgs.nixlore.dev>
In-Reply-To: <468755@nixpkgs.nixlore.dev>
References: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755#issuecomment-3623666246
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok so apparently i was wrong, i think it's obs who wants libvacodec v62 and the plugin has v61, so the issue is that the package uses a library that's too "old" (aka `ffmpeg_7`); But sadly it ain't as simple as just using the latest version of ffmpeg cuz it returns a build error:
```
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash ALLOW_STATIC=no JPEG_DIR=/nix/store/978afdy60i94ffw14rxsmpxr552v8xry-libjpeg-turbo-3.1.2-dev JPEG_LIB=/nix/store/li2pfjskp7ijvs29bx2077b6ggq42v0k-libjpeg-turbo-3.1.2/lib IMOBILEDEV_DIR=/nix/store/v4dcq063mr8qxpbl8bxd9byap9nn1v41-libimobiledevice-1.4.0-dev IMOBILEDEV_DIR=/nix/store/dcy9m763cbw96cjfcr9y8s6wy5sjs3h5-libimobiledevice-1.4.0 LIBOBS_INCLUDES=/nix/store/99ibvmrnklkkrrnvd8b4481l1z46jn6a-obs-studio-32.0.1/include/obs FFMPEG_INCLUDES=/nix/store/smns0ny2jjfs4vm2y4zv0bdanwx00fdy-ffmpeg-8.0-lib LIBUSBMUXD=libusbmuxd-2.0 LIBIMOBILEDEV=libimobiledevice-1.0
g++ -std=c++17 -Wall -fPIC -Isrc/ -I/nix/store/978afdy60i94ffw14rxsmpxr552v8xry-libjpeg-turbo-3.1.2-dev/include -I/nix/store/xada5k78yx2775azs478ziwr3k6yxsli-libusbmuxd-2.1.1/include -I/nix/store/v4dcq063mr8qxpbl8bxd9byap9nn1v41-libimobiledevice-1.4.0-dev/include -I/nix/store/9zcpivkl1r7ic1w3aq687dpkdw7bgywh-libplist-2.7.0-dev/include -I/nix/store/99ibvmrnklkkrrnvd8b4481l1z46jn6a-obs-studio-32.0.1/include/obs -I/nix/store/smns0ny2jjfs4vm2y4zv0bdanwx00fdy-ffmpeg-8.0-lib  -lturbojpeg -lusbmuxd-2.0 -limobiledevice-1.0 -lplist-2.0 -lobs -shared src/device_discovery.cc src/ffmpeg_decode.cc src/mdns_discovery.cc src/mjpeg_decode.cc src/net.cc src/plugin.cc src/proxy.cc src/source.cc src/sys/unix/cmd.cc src/sys/unix/util.cc  -o build/droidcam-obs.so
src/ffmpeg_decode.cc: In member function 'int FFMpegDecoder::init(uint8_t*, AVCodecID, bool)':
src/ffmpeg_decode.cc:123:36: error: 'FF_PROFILE_AAC_LOW' was not declared in this scope; did you mean 'AV_PROFILE_AAC_LOW'?
  123 |                 decoder->profile = FF_PROFILE_AAC_LOW;
      |                                    ^~~~~~~~~~~~~~~~~~
      |                                    AV_PROFILE_AAC_LOW
src/mdns_discovery.cc: In function 'int query_callback(int, const sockaddr*, size_t, mdns_entry_type_t, uint16_t, uint16_t, uint16_t, uint32_t, const void*, size_t, size_t, size_t, size_t, size_t, void*)':
src/mdns_discovery.cc:106:32: warning: 'in_addr' may be used uninitialized [-Wmaybe-uninitialized]
  106 |     fromaddrstr.str = inet_ntop(from->sa_family, in_addr, addrbuffer, (socklen_t)addrlen);
      |                       ~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
src/mdns_discovery.cc:89:11: note: 'in_addr' was declared here
   89 |     void *in_addr;
      |           ^~~~~~~
src/source.cc: In function 'int basic_http(socket_t, char*, size_t, const char*, size_t)':
src/source.cc:659:14: warning: comparison of integer expressions of different signedness: 'int' and 'const size_t' {aka 'const long unsigned int'} [-Wsign-compare]
  659 |     while (i < maxlen) {
      |            ~~^~~~~~~~
src/source.cc:680:19: warning: comparison of integer expressions of different signedness: 'int' and 'const size_t' {aka 'const long unsigned int'} [-Wsign-compare]
  680 |     for (i = 0; i < maxlen; i++) {
      |                 ~~^~~~~~~~
src/source.cc: In function 'void settings_migration(obs_data_t*, droidcam_obs_source*)':
src/source.cc:844:58: warning: comparison of integer expressions of different signedness: 'int' and 'long unsigned int' [-Wsign-compare]
  844 |     if (video_resolution_int > 0 && video_resolution_int < ARRAY_LEN(Resolutions)) {
make: *** [Makefile:51: build/droidcam-obs.so] Error 1
```
