From: "andi242" <andi242@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: google drive broken in unstable (25.11)
Date: Fri, 29 Aug 2025 04:32:35 +0000
Message-ID: <438121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438121
X-GitHub-Login: andi242
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I am currently on unstable (using flakes) and using Gnome and Online Accounts for connecting to my Google account.
Until recently gdrive was accessible via Nautilus (file manager), but since a few days it throws an error (see screenshot).

What I tested so far:
- install VM (see `steps to reproduce`)
- try different kernels (6.12, latest, lqx)

This is not account related, I tried several google accounts.
Onedrive/Nextcloud are working fine, it's only google drive that's broken.

Since I have no clue where to look at, it might also be an upstream issue.
I attached the nvd output to show the packages having been updated in the 25.05 --> unstable switch.

### Steps to reproduce

- clean install a VM from installer iso (25.05, GNOME 48.2)
- test google drive ✅
- update/switch channel to unstable and rebuild (25.11, GNOME 48.4)
- gdrive error ❌

### Expected behaviour

google drive working

### Screenshots

https://github.com/user-attachments/assets/b46129d1-f48b-4d2a-a8ee-57d0a76d87ed

### Relevant log output
```console
<<< system-5-link
>>> system-6-link
Version changes:
[C.]  #001  abseil-cpp               20210324.2, 20250127.1 -> 20250127.1 x2
[U.]  #002  alsa-lib                 1.2.13 x2 -> 1.2.14 x2
[U.]  #003  alsa-ucm-conf            1.2.12 x2 -> 1.2.14 x2
[U.]  #004  apr                      1.7.5 -> 1.7.6
[U.]  #005  audit                    4.1.0-bin, 4.1.0-lib x2 -> 4.1.1-unstable-2025-08-01-lib x2
[U.]  #006  aws-c-auth               0.8.1 -> 0.9.0
[U.]  #007  aws-c-cal                0.8.0 -> 0.9.2
[U.]  #008  aws-c-common             0.10.3 -> 0.12.4
[U.]  #009  aws-c-compression        0.3.0 -> 0.3.1
[U.]  #010  aws-c-event-stream       0.5.0 -> 0.5.5
[U.]  #011  aws-c-http               0.9.2 -> 0.10.4
[U.]  #012  aws-c-io                 0.15.3 -> 0.21.2
[U.]  #013  aws-c-mqtt               0.11.0 -> 0.13.3
[U.]  #014  aws-c-s3                 0.7.1 -> 0.8.6
[U.]  #015  aws-c-sdkutils           0.2.1 -> 0.2.4
[U.]  #016  aws-checksums            0.2.2 -> 0.2.7
[U.]  #017  aws-crt-cpp              0.29.4 -> 0.33.1
[U.]  #018  aws-sdk-cpp              1.11.448 -> 1.11.612
[U.]  #019  bash                     5.2p37 x2 -> 5.3p3 x2
[U*]  #020  bash-interactive         5.2p37 x2, 5.2p37-doc, 5.2p37-info, 5.2p37-man -> 5.3p3 x2, 5.3p3-doc, 5.3p3-info, 5.3p3-man
[U.]  #021  bc                       1.08.1 -> 1.08.2
[U*]  #022  bind                     9.20.9-host, 9.20.9-lib, 9.20.9-man -> 9.20.11-host, 9.20.11-lib, 9.20.11-man
[U*]  #023  bluez                    5.80 x2 -> 5.83 x2
[U.]  #024  bootspec                 1.0.0 -> 1.0.1
[U.]  #025  brltty                   6.7 -> 6.8
[U.]  #026  btrfs-progs              6.14 -> 6.15
[U.]  #027  cairo                    1.18.2 x2 -> 1.18.4 x2
[U.]  #028  cracklib                 2.10.0 x2 -> 2.10.3 x2
[U.]  #029  cryptsetup               2.7.5 x2 -> 2.8.0 x2
[U*]  #030  cups                     2.4.11, 2.4.11-lib, 2.4.11-man -> 2.4.12, 2.4.12-lib, 2.4.12-man
[C.]  #031  dav1d                    1.5.1 x2, 1.5.1-dev -> 1.5.1 x2
[U.]  #032  dhcpcd                   10.1.0 -> 10.2.4
[U*]  #033  e2fsprogs                1.47.2, 1.47.2-bin, 1.47.2-info, 1.47.2-man -> 1.47.3, 1.47.3-bin, 1.47.3-info, 1.47.3-man
[U.]  #034  elfutils                 0.192 x2 -> 0.193 x2
[U.]  #035  ell                      0.76 x2 -> 0.78 x2
[U*]  #036  epiphany                 48.3 -> 48.5
[U.]  #037  ethtool                  6.14 -> 6.15
[U*]  #038  evince                   48.0 -> 48.1
[U.]  #039  exempi                   2.6.5 -> 2.6.6
[U.]  #040  fluidsynth               2.4.4 -> 2.4.6
[U*]  #041  fontconfig               2.16.0 x2, 2.16.0-bin, 2.16.0-lib x2 -> 2.16.2 x2, 2.16.2-bin, 2.16.2-lib x2
[U.]  #042  freerdp                  3.15.0 -> 3.16.0
[C*]  #043  fuse                     2.9.9, 2.9.9-bin, 2.9.9-man, 3.16.2, 3.16.2-bin, 3.16.2-man -> 2.9.9, 2.9.9-bin, 2.9.9-man, 3.17.2, 3.17.2-bin, 3.17.2-man
[U.]  #044  game-music-emu           0.6.3 -> 0.6.4
[C.]  #045  gcc                      14.3.0, 14.3.0-lib x2, 14.3.0-libgcc x2 -> 14.3.0-lib x2, 14.3.0-libgcc x2
[U.]  #046  gettext                  0.22.5 -> 0.25.1
[U.]  #047  glycin-loaders           1.2.1 -> 1.2.3
[U*]  #048  gnome-control-center     48.2 -> 48.4
[U*]  #049  gnome-maps               48.4 -> 48.6
[U*]  #050  gnome-online-accounts    3.54.3, 3.54.3-man -> 3.54.5, 3.54.5-man
[U*]  #051  gnome-shell              48.2 -> 48.4
[U*]  #052  gnome-user-share         48.0 -> 48.1
[U*]  #053  gnugrep                  3.11 x2, 3.11-info -> 3.12 x2, 3.12-info
[U.]  #054  gnum4                    1.4.19 x2 -> 1.4.20 x2
[U.]  #055  gnutls                   3.8.9 x2 -> 3.8.10 x2
[U.]  #056  gperftools               2.15 -> 2.17
[U.]  #057  gpgme                    1.24.2 -> 1.24.3
[U.]  #058  gssdp                    1.6.3 -> 1.6.4
[U.]  #059  gst-devtools             1.26.0 -> 1.26.3
[U.]  #060  gst-editing-services     1.26.0 -> 1.26.3
[U.]  #061  gst-libav                1.26.0 -> 1.26.3
[U.]  #062  gst-plugins-bad          1.26.0 -> 1.26.3
[U.]  #063  gst-plugins-base         1.26.0 x2 -> 1.26.3 x2
[U.]  #064  gst-plugins-good         1.26.0 x2 -> 1.26.3 x2
[U.]  #065  gst-plugins-rs           0.13.5 -> 0.14.1
[U.]  #066  gst-plugins-ugly         1.26.0 -> 1.26.3
[U.]  #067  gst-rtsp-server          1.26.0 -> 1.26.3
[U.]  #068  gstreamer                1.26.0 x2 -> 1.26.3 x2
[U.]  #069  gtest                    1.16.0 -> 1.17.0 x2
[U.]  #070  gumbo                    0.13.0 -> 0.13.1
[U.]  #071  gupnp                    1.6.8 -> 1.6.9
[U.]  #072  harfbuzz                 10.2.0 x2 -> 11.2.1 x2
[U.]  #073  harfbuzz-icu             10.2.0 -> 11.2.1
[U.]  #074  hidapi                   0.14.0 -> 0.15.0
[U.]  #075  hwdata                   0.393 x2 -> 0.398 x2
[U.]  #076  iana-etc                 20250108 -> 20250505
[U.]  #077  ibus                     1.5.31 -> 1.5.32
[U.]  #078  imath                    3.1.12 -> 3.2.0
[U.]  #079  inih                     58 -> 60
[U*]  #080  iproute2                 6.14.0 -> 6.15.0
[U.]  #081  iso-codes                4.17.0 x2 -> 4.18.0 x2
[U.]  #082  jq                       1.7.1, 1.7.1-bin -> 1.8.1, 1.8.1-bin
[U*]  #083  kbd                      2.7.1 x2 -> 2.8.0 x4, 2.8.0-man
[U*]  #084  kexec-tools              2.0.29 x2 -> 2.0.31 x2
[U*]  #085  less                     668, 668-man -> 679, 679-man
[U.]  #086  libSM                    1.2.5 -> 1.2.6
[U.]  #087  libajantv2               17.1.3 -> 17.5.0
[U.]  #088  libaom                   3.11.0 x2, 3.11.0-bin, 3.11.0-dev -> 3.12.1 x2
[U.]  #089  libarchive               3.8.0-lib x2 -> 3.8.1-lib x2
[U.]  #090  libass                   0.17.3 x2 -> 0.17.4 x2
[U.]  #091  libavif                  1.2.1 -> 1.3.0
[U.]  #092  libbpf                   1.5.0 x2 -> 1.6.1 x2
[U.]  #093  libcamera                0.5.0 x2 -> 0.5.2 x2
[U*]  #094  libcap                   2.75, 2.75-doc, 2.75-lib x2, 2.75-man -> 2.76, 2.76-doc, 2.76-lib x4, 2.76-man
[U.]  #095  libcpuid                 0.7.1 -> 0.8.0
[U.]  #096  libde265                 1.0.15 -> 1.0.16
[U.]  #097  libdecor                 0.2.2 -> 0.2.3
[U.]  #098  libdeflate               1.23 x2 -> 1.24 x2
[U.]  #099  libdrm                   2.4.124 x2, 2.4.124-bin, 2.4.124-dev -> 2.4.125 x2, 2.4.125-bin, 2.4.125-dev
[U.]  #100  libedit                  20240808-3.1 -> 20250104-3.1
[U.]  #101  libffi                   3.4.8 x2, 3.4.8-dev -> 3.5.1 x2, 3.5.1-dev
[U.]  #102  libfido2                 1.15.0 x2 -> 1.16.0 x2
[U.]  #103  libgcrypt                1.10.3-lib x2 -> 1.11.1-lib x2
[U.]  #104  libgit2                  1.9.0-lib -> 1.9.1-lib
[U.]  #105  libgpg-error             1.51 x2 -> 1.55 x2
[U.]  #106  libgphoto2               2.5.31 -> 2.5.32
[U.]  #107  libidn                   1.42 -> 1.43
[U.]  #108  libimobiledevice-glue    1.3.1 -> 1.3.2
[U.]  #109  libinput                 1.27.1 -> 1.29.0
[U.]  #110  libjpeg-turbo            3.0.4 x2 -> 3.1.1 x2
[U.]  #111  libluv                   1.50.0-1 -> 1.51.0-1
[U.]  #112  libmicrohttpd            1.0.1 x2 -> 1.0.2 x2
[C.]  #113  libmpc                   1.3.1 x2 -> 1.3.1
[U.]  #114  libmpg123                1.32.10 x2 -> 1.33.0 x2
[U.]  #115  libndctl                 79, 79-man -> 82, 82-man
[U.]  #116  libnftnl                 1.2.9 x2 -> 1.3.0 x2
[U.]  #117  libnvme                  1.11.1 -> 1.15
[U.]  #118  libogg                   1.3.5 x2 -> 1.3.6 x2
[U.]  #119  libopenmpt               0.7.15 x2 -> 0.8.2 x2
[U.]  #120  libphonenumber           9.0.3 -> 9.0.12
[U.]  #121  libplist                 2.6.0 -> 2.7.0
[U.]  #122  libpng-apng              1.6.46 x2 -> 1.6.49 x2
[U.]  #123  libproxy                 0.5.9 -> 0.5.10
[U*]  #124  libressl                 4.0.0, 4.0.0-man, 4.0.0-nc -> 4.1.0, 4.1.0-man, 4.1.0-nc
[C.]  #125  libsoup                  2.74.3, 3.6.5 -> 3.6.5
[U.]  #126  libtpms                  0.10.0 x2 -> 0.10.1 x2
[U.]  #127  libunwind                1.8.1 x2 -> 1.8.2 x2
[U.]  #128  liburcu                  0.15.2 -> 0.15.3
[U.]  #129  liburing                 2.9 -> 2.11
[U.]  #130  libusb                   1.0.28 x2 -> 1.0.29 x2
[U.]  #131  libusbmuxd               2.1.0 -> 2.1.1
[C.]  #132  libvmaf                  3.0.0 x2, 3.0.0-dev -> 3.0.0 x2
[U.]  #133  libvoikko                4.3.2 -> 4.3.3
[U.]  #134  libwacom                 2.15.0 -> 2.16.1
[U.]  #135  libwebp                  1.5.0 x4 -> 1.6.0 x4
[C.]  #136  libxcrypt                4.4.38 x3 -> 4.4.38 x2
[U.]  #137  libxkbcommon             1.8.1 -> 1.10.0
[U.]  #138  libxml2                  2.13.8 x2 -> 2.14.5 x2
[U.]  #139  lilv                     0.24.24 x2 -> 0.24.26 x2
[C.]  #140  linux                    6.16.3, 6.16.3-modules, 6.16.3-modules-shrunk -> 6.16.3, 6.16.3-modules x2, 6.16.3-modules-shrunk
[U.]  #141  linux-headers            6.12.7 -> 6.16
[U.]  #142  linux-headers-static     6.12.7 -> 6.16
[U*]  #143  linux-pam                1.6.1 x2, 1.6.1-doc, 1.6.1-man -> 1.7.1 x2, 1.7.1-doc, 1.7.1-man
[U.]  #144  llhttp                   9.2.1 -> 9.3.0
[U.]  #145  lm-sensors               3.6.0 -> 3.6.2
[U.]  #146  lowdown                  1.3.2-lib -> 2.0.2-lib
[U.]  #147  lttng-ust                2.13.8 x2 -> 2.14.0 x2
[U*]  #148  lvm2                     2.03.31, 2.03.31-bin, 2.03.31-lib x2, 2.03.31-man -> 2.03.33, 2.03.33-bin, 2.03.33-lib x2, 2.03.33-man
[C.]  #149  lzo                      2.10 -> 2.10 x2
[U*]  #150  man-db                   2.13.0, 2.13.0-doc -> 2.13.1, 2.13.1-doc
[U.]  #151  mbedtls                  3.6.3 x2 -> 3.6.4 x2
[U.]  #152  mcpp                     2.7.2.1 -> 2.7.2.2
[U.]  #153  mesa                     25.0.7 -> 25.2.1
[U.]  #154  mesa-libgbm              25.0.1 -> 25.1.0
[U.]  #155  mpdecimal                4.0.0 x2 -> 4.0.1 x2
[C.]  #156  mpfr                     4.2.2 x2 -> 4.2.2
[U.]  #157  mpg123                   1.32.10 x2 -> 1.33.0 x2
[U*]  #158  mtools                   4.0.48 -> 4.0.49
[U.]  #159  mupdf                    1.25.3, 1.25.3-bin -> 1.26.1, 1.26.1-bin
[U.]  #160  mutter                   48.3.1 -> 48.4
[U*]  #161  nano                     8.4, 8.4-info -> 8.6, 8.6-info
[U*]  #162  nautilus                 48.2 -> 48.3
[U.]  #163  neon                     0.32.5 -> 0.34.2
[U.]  #164  nettle                   3.10.1 x2 -> 3.10.2 x2
[U.]  #165  nftables                 1.1.3 -> 1.1.4
[U.]  #166  nghttp2                  1.65.0-lib x2 -> 1.66.0-lib x2
[U.]  #167  nixos-system-nixos       25.05.808864.4e7667a90c16 -> 25.11pre851350.3b9f00d7a7bf
[U.]  #168  noto-fonts-color-emoji   2.047 -> 2.048
[U.]  #169  nsncd                    1.5.1 -> 1.5.2
[U.]  #170  nss-cacert               3.113.1, 3.113.1-p11kit -> 3.114, 3.114-p11kit
[U.]  #171  ocl-icd                  2.3.2 x2 -> 2.3.3 x2
[U.]  #172  openal-soft              1.24.2 -> 1.24.3
[U.]  #173  openexr                  3.2.4 -> 3.3.4
[U.]  #174  openfec                  1.4.2.11 x2 -> 1.4.2.12 x2
[U*]  #175  openresolv               3.13.2 -> 3.16.5
[U.]  #176  openssl                  3.4.2 x2 -> 3.5.1 x2
[U*]  #177  orca                     48.2 -> 48.6
[U.]  #178  osinfo-db                20250124 -> 20250606
[U*]  #179  patch                    2.7.6 -> 2.8
[U.]  #180  pciutils                 3.13.0 -> 3.14.0
[C*]  #181  perl                     5.40.0, 5.40.0-env x4, 5.40.0-man -> 5.40.0, 5.40.0-env x3, 5.40.0-man
[U.]  #182  pixman                   0.44.2 x2 -> 0.46.2 x2
[U.]  #183  poppler-glib             25.05.0 -> 25.07.0
[U.]  #184  poppler-utils            25.05.0 -> 25.07.0
[U.]  #185  protobuf                 21.12, 30.2 -> 31.1
[U.]  #186  publicsuffix-list        0-unstable-2025-03-12 x2 -> 0-unstable-2025-07-22 x2
[U.]  #187  python3                  3.12.11 x3, 3.12.11-env x4 -> 3.13.6 x2, 3.13.6-env x4
[U.]  #188  readline                 8.2p13 x2 -> 8.3p1 x2
[U.]  #189  s2n-tls                  1.5.17 -> 1.5.23
[U.]  #190  samba                    4.20.8 -> 4.22.3
[U.]  #191  sane-backends            1.3.1 -> 1.4.0
[U.]  #192  sbc                      2.0 x2 -> 2.1 x2
[U.]  #193  sdl3                     3.2.14-lib -> 3.2.20-lib
[U*]  #194  shadow                   4.17.4, 4.17.4-man, 4.17.4-su -> 4.18.0, 4.18.0-man, 4.18.0-su
[U.]  #195  soundtouch               2.3.3 -> 2.4.0
[U.]  #196  sqlite                   3.48.0 x2 -> 3.50.2 x2
[U*]  #197  strace                   6.15, 6.15-man -> 6.16, 6.16-man
[U.]  #198  svt-av1                  2.3.0 x2 -> 3.0.2 x2
[U.]  #199  taglib                   2.0.2 -> 2.1
[U.]  #200  tbb                      2021.11.0, 2021.11.0-dev -> 2021.12.0
[U.]  #201  tcl                      8.6.15 -> 8.6.16
[U.]  #202  tevent                   0.16.2 -> 0.17.0
[U.]  #203  texlive-bin              2024 -> 2025
[U.]  #204  thin-provisioning-tools  1.1.0 -> 1.2.1
[U*]  #205  totem                    43.1 -> 43.2
[U.]  #206  tree-sitter              0.25.3 -> 0.25.6
[U.]  #207  umockdev                 0.19.1 -> 0.19.2
[C*]  #208  util-linux               2.41.1-bin, 2.41.1-lib, 2.41.1-login, 2.41.1-man, 2.41.1-mount, 2.41.1-swap -> 2.41.1-bin, 2.41.1-lastlog, 2.41.1-lib, 2.41.1-login, 2.41.1-man, 2.41.1-mount, 2.41.1-swap
[U.]  #209  v4l-utils                1.24.1 x2 -> 1.30.1 x2
[U.]  #210  vte                      0.80.1 x3 -> 0.80.3 x3
[U.]  #211  vulkan-headers           1.4.313.0 -> 1.4.321.0
[U.]  #212  vulkan-loader            1.4.313.0 x2 -> 1.4.321.0 x2
[U.]  #213  wayland                  1.23.1 x2 -> 1.24.0 x2
[C.]  #214  webrtc-audio-processing  1.3 x2 -> 1.3, 2.1 x2
[U.]  #215  wireless-regdb           2025.02.20-zstd -> 2025.07.10-zstd
[U.]  #216  xf86-video-fbdev         0.5.0 -> 0.5.1
[U.]  #217  xfsprogs                 6.13.0, 6.13.0-bin -> 6.15.0, 6.15.0-bin
[U.]  #218  xkeyboard-config         2.44 -> 2.45
[U*]  #219  xprop                    1.2.7 -> 1.2.8
[U*]  #220  xrandr                   1.5.2 -> 1.5.3
[U*]  #221  xterm                    397 -> 401
[U.]  #222  zix                      0.4.2 x2 -> 0.6.2 x2
Added packages:
[A.]  #01  etc-gai.conf                  <none>
[A.]  #02  fstrm                         0.6.1
[A+]  #03  hostname-debian               3.25, 3.25-man
[A.]  #04  hostname-hostname-debian      3.25
[A.]  #05  libtraceevent                 1.8.4
[A.]  #06  libtracefs                    1.8.2
[A.]  #07  libx11                        1.8.12 x2
[A.]  #08  libxau                        1.0.12 x2
[A.]  #09  libxdmcp                      1.1.5 x2
[A.]  #10  libxext                       1.3.6 x2
[A.]  #11  lmdb                          0.9.33
[A+]  #12  nixos-rebuild-ng              0.0.0
[A.]  #13  python3.13-argcomplete        3.6.2
[A.]  #14  python3.13-dbus-python        1.4.0
[A.]  #15  python3.13-dnspython          2.7.0
[A.]  #16  python3.13-greenlet           3.2.3
[A.]  #17  python3.13-gst-python         1.26.0
[A.]  #18  python3.13-libevdev           0.12
[A.]  #19  python3.13-markdown           3.8.2
[A.]  #20  python3.13-msgpack            1.1.1
[A.]  #21  python3.13-packaging          25.0
[A.]  #22  python3.13-psutil             7.0.0
[A.]  #23  python3.13-pycairo            1.28.0
[A.]  #24  python3.13-pycups             2.0.4
[A.]  #25  python3.13-pycurl             7.45.6
[A.]  #26  python3.13-pygobject          3.50.0
[A.]  #27  python3.13-pynvim             0.5.2
[A.]  #28  python3.13-pysmbc             1.0.25.1
[A.]  #29  python3.13-pyudev             0.24.3
[A.]  #30  python3.13-pyxdg              0.28
[A.]  #31  python3.13-setproctitle       1.3.6
[A.]  #32  python3.13-six                1.17.0
[A.]  #33  unit-gcr-ssh-agent.service    <none>
[A.]  #34  unit-gcr-ssh-agent.socket     <none>
[A.]  #35  unit-getty.target             <none>
[A.]  #36  unit-lastlog2-import.service  <none>
Removed packages:
[R-]  #01  NetworkManager-fortisslvpn-gnome  1.4.0
[R-]  #02  NetworkManager-iodine-gnome       1.2.0-unstable-2024-11-02
[R-]  #03  NetworkManager-l2tp-gnome         1.20.20
[R-]  #04  NetworkManager-openconnect        1.2.10
[R-]  #05  NetworkManager-openvpn            1.12.0
[R-]  #06  NetworkManager-sstp-gnome         1.3.2
[R-]  #07  NetworkManager-vpnc               1.4.0
[R.]  #08  append-initrd-secrets             <none>
[R.]  #09  audit-disable                     <none>
[R.]  #10  audit-stop                        <none>
[R.]  #11  celt                              0.11.3 x2
[R-]  #12  command-not-found                 <none>
[R.]  #13  gmp                               6.3.0
[R.]  #14  iodine                            0.8.0
[R.]  #15  isl                               0.20
[R.]  #16  ldb                               2.9.2
[R.]  #17  libX11                            1.8.12 x2
[R.]  #18  libXau                            1.0.12 x2
[R.]  #19  libXdmcp                          1.1.5 x2
[R.]  #20  libXext                           1.3.6 x2
[R.]  #21  libgdata                          0.18.1
[R.]  #22  mount-pstore.sh                   <none>
[R-]  #23  net-tools                         2.10
[R-]  #24  nixos-rebuild                     <none>
[R.]  #25  onnxruntime                       1.22.0
[R.]  #26  openconnect                       9.12
[R.]  #27  openfortivpn                      1.23.1
[R.]  #28  openvpn                           2.6.14
[R.]  #29  perl5.40.0-DBD-SQLite             1.74
[R.]  #30  perl5.40.0-DBI                    1.644
[R.]  #31  perl5.40.0-String-ShellQuote      1.04
[R.]  #32  python3.12-argcomplete            3.5.3
[R.]  #33  python3.12-dbus-python            1.4.0
[R.]  #34  python3.12-dnspython              2.7.0
[R.]  #35  python3.12-greenlet               3.2.1
[R.]  #36  python3.12-gst-python             1.26.0
[R.]  #37  python3.12-libevdev               0.11
[R.]  #38  python3.12-markdown               3.7
[R.]  #39  python3.12-msgpack                1.1.0
[R.]  #40  python3.12-packaging              24.2
[R.]  #41  python3.12-psutil                 7.0.0
[R.]  #42  python3.12-pycairo                1.27.0
[R.]  #43  python3.12-pycups                 2.0.4
[R.]  #44  python3.12-pycurl                 7.45.3-unstable-2024-10-17
[R.]  #45  python3.12-pygobject              3.50.0
[R.]  #46  python3.12-pynvim                 0.5.2
[R.]  #47  python3.12-pysmbc                 1.0.25.1
[R.]  #48  python3.12-pyudev                 0.24.3
[R.]  #49  python3.12-pyxdg                  0.28
[R.]  #50  python3.12-setproctitle           1.3.5
[R.]  #51  python3.12-six                    1.17.0
[R.]  #52  sstp-client-unstable              2023-03-25
[R.]  #53  stoken                            0.93
[R.]  #54  strongswan                        5.9.14
[R.]  #55  unit-audit.service                <none>
[R.]  #56  unit-mount-pstore.service         <none>
[R.]  #57  vpnc-scripts-unstable             2023-01-03
[R.]  #58  vpnc-unstable                     2024-12-20
[R.]  #59  xl2tpd                            1.3.19
Closure size: 1601 -> 1574 (1560 paths added, 1587 paths removed, delta -27, disk usage -463.6MiB).
```
### Additional context

other log output:
```bash
# journalctl --user -u gvfs-daemon.service
Aug 29 06:18:28 nixos-pc .gvfsd-wsdd-wra[10373]: Failed to spawn the wsdd daemon: Failed to execute child process “wsdd” (No such file or directory)
Aug 29 06:18:28 nixos-pc .gvfsd-network-[10355]: Couldn't create directory monitor on wsdd:///. Error: Automount failed: Failed to spawn the underlying wsdd daemon.
```
### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.16.3-lqx1, NixOS, 25.11 (Xantusia), 25.11.20250827.8a6d542`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/r6g8ksyz42q28va8qjd021fwlxs010xw-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/438121
