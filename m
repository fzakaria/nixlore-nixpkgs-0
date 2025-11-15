From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: broken after staging-next 2025-11-02 merge
Date: Sat, 15 Nov 2025 20:54:27 +0000
Message-ID: <461890.c3536880156@nixpkgs.nixlore.dev>
In-Reply-To: <461890@nixpkgs.nixlore.dev>
References: <461890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461890#issuecomment-3536880156
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, looking at the diff between the old & new derivation, it looks like a bunch of libraries are missing from `NIX_LDFLAGS`:

Before (/nix/store/4qvvminp6xpnc2rcczkyczsk0dwc6axh-wine-10.0.drv):
```
-rpath /nix/store/nxhld8mka5m1abx4xhwcpjlpx5a1jp73-gcc-14.3.0-lib/lib
-rpath /nix/store/plaimb04qb0l13ialqzfs7hq2iy7d65s-freetype-2.13.3/lib
-rpath /nix/store/yfg2y902js9mxqq77w6pwyk69q4fl6dj-perl-5.40.0/lib
-rpath /nix/store/cp9jvjxvf6lwi5i3qn3m2h21cjhb07cv-libunwind-1.8.3/lib
-rpath /nix/store/xgfgab0ijagcwd2qhvg2h2amzwk0lq4j-libcap-2.76-lib/lib
-rpath /nix/store/p6m9nzh0y6bymwdnsl05mp805w817kj6-cups-2.4.14-lib/lib
-rpath /nix/store/ci5q69n839nzgxkxh211nsh0g2i4mjdg-dbus-1.14.10-lib/lib
-rpath /nix/store/wg3xxmq7xvgfnky2jcnl976iahvbcmc6-cairo-1.18.4/lib
-rpath /nix/store/7k5kmf4glwzs8s9rr590p30d66cx33yi-unixODBC-2.3.12/lib
-rpath /nix/store/30np1m1qwv72nb25k6agw7ndgplmrkdg-samba-4.22.5/lib
-rpath /nix/store/gnyh7xnx99yckdz8175azyl1f36kkjmg-ncurses-6.5/lib
-rpath /nix/store/zhna9bjjwxw638dlbkb0z5jf3mpdi0bd-libva-2.22.0/lib
-rpath /nix/store/jpb36fprxqi5whj593ybqg2zp31nziy9-libpcap-1.10.5-lib/lib
-rpath /nix/store/bkh22f3ra2bwardmq2v8nycy07lx1303-v4l-utils-1.30.1/lib
-rpath /nix/store/ic0pcsq2qq8wz9n93wvsiwhznzi1yc8j-sane-backends-1.4.0/lib
-rpath /nix/store/gfpls1v2mhml8xba98qwhk7skyrps0b8-libgphoto2-2.5.32/lib
-rpath /nix/store/pziisx0hhzmvvd6zj0jk1836dkmq474s-krb5-1.22.1-lib/lib
-rpath /nix/store/aq21rf0p3jqwacqlpj17cqrnh7srknv2-fontconfig-2.17.1-lib/lib
-rpath /nix/store/3005qkwfd3znyn69gli6cpwhimy2053v-alsa-lib-1.2.14/lib
-rpath /nix/store/n9ck98qh9rcq5cxsaximm8417iwn48vl-libpulseaudio-17.0/lib
-rpath /nix/store/myvx0cncyn48ni1i7mggc54r56c6v4ir-libxinerama-1.1.5/lib
-rpath /nix/store/nq5chlnmhrpqz797z1hydzbs6gs39xm5-systemd-minimal-libs-258/lib
-rpath /nix/store/k9lmxsny3hf9zd7h5fnq5j5lwynjwrnk-vulkan-loader-1.4.328.0/lib
-rpath /nix/store/7kibvd83d2rs5mx94l5zv3q1xh9d1vq7-sdl2-compat-2.32.56/lib
-rpath /nix/store/qbrgvzjnxpqhaq6v91cjd70dg5iypcxp-libusb-1.0.29/lib
-rpath /nix/store/mcj7wy7cwjxmgrrg1rgvvnk26gc3k4f0-gstreamer-1.26.5/lib
-rpath /nix/store/0dkwimwph89rji2wy7gqsy0mjq7vd0cs-gst-plugins-base-1.26.5/lib
-rpath /nix/store/03nvzsw5aldrpdcc2gv0npnyiw9jhvq0-gst-plugins-good-1.26.5/lib
-rpath /nix/store/xcc6jkxcd3b3acxxdypjsfklpnsykfgk-gst-plugins-ugly-1.26.5/lib
-rpath /nix/store/c53l5nr7p3nns6i1x5rdylr5fs1bcgi5-gst-libav-1.26.5/lib
-rpath /nix/store/ry05zdyqwmvinzdrk0j6qdcvcya9hxrl-gst-plugins-bad-1.26.5/lib
-rpath /nix/store/q9drdjh5h5xl2kf2458lsax5fm7grv51-gtk+3-3.24.49/lib
-rpath /nix/store/zlcdcvj1msm66zi0l3z84xq1v742k6km-glib-2.84.4/lib
-rpath /nix/store/5kd9bzlkk826faf1g61accnwmzxcpzvx-opencl-headers-2025.07.22/lib
-rpath /nix/store/2jg7zh0057if2i2sl3hxmcrxigjhqcd5-ocl-icd-2.3.4/lib
-rpath /nix/store/wsicn8661w8kci04v1xdgp67mv606b7b-openssl-3.6.0/lib
-rpath /nix/store/fbw8ndya1mx770f4qc3gyz7sd735alw8-gnutls-3.8.10/lib
-rpath /nix/store/kvpccisi1rkyigh8wmj4k31bic67d2zc-glu-9.0.3/lib
-rpath /nix/store/6i950acd7wgnfm120qvbf1hn20l52k48-libglvnd-1.7.0/lib
-rpath /nix/store/fq9l7a5w7kl5y0fsl92plfaymxmfq591-libdrm-2.4.126/lib
-rpath /nix/store/7jznx7csk1gwysys27b41iidxqvj3iiv-libx11-1.8.12/lib
-rpath /nix/store/2ypv7xc001jzx50g39fl65sszwr2x5hg-libxcomposite-0.4.6/lib
-rpath /nix/store/ajyljb11pkzl0fr85yrhd706sdsny4zz-libxcursor-1.2.3/lib
-rpath /nix/store/dx40kpvmsppjh76axzl5mz3ff61dkrkx-libxext-1.3.6/lib
-rpath /nix/store/s6hwazjp6839f0phj7321b0n06a58xqm-libxfixes-6.0.2/lib
-rpath /nix/store/00bqh3lxmhmz40n36cymnyzdcphshx6y-libxi-1.8.2/lib
-rpath /nix/store/5h4al3i9f82y7hs6ijgvlwc33w7a7wb7-libxrandr-1.5.4/lib
-rpath /nix/store/1zy5gjbgcza5jk51jwzfwgn7vaqjgqj7-libxrender-0.9.12/lib
-rpath /nix/store/rjm52c7dn5731sj348i13ym8q5i1s7fj-libxxf86vm-1.1.6/lib
-rpath /nix/store/ibbqh1yzwhj46zv0z1xz6f3ilmvg3xnq-wayland-1.24.0/lib
-rpath /nix/store/r3vc5cr29bpyfgg7jf278x3rwid6hfrn-wayland-scanner-1.24.0/lib
-rpath /nix/store/jf7hyb6rm402bprkhc7wfcmji17a0ydv-libxkbcommon-1.11.0/lib
-rpath /nix/store/3hwjvqdypv6pf3h0dh32sk44p4mbr15a-wayland-protocols-1.45/lib
-rpath /nix/store/n3gj7c2fyvacpb3m1iniad27h968xy1b-wayland-1.24.0-dev/lib
-rpath /nix/store/fac96h17pm7zdc1c8spriy5y5v0xf19q-libxkbcommon-1.11.0-dev/lib
-rpath /nix/store/qc1rysv6yaf27w39hywgaf8kz118j3p5-mesa-libgbm-25.1.0/lib
-rpath /nix/store/n9ck98qh9rcq5cxsaximm8417iwn48vl-libpulseaudio-17.0/lib/pulseaudio
-rpath /nix/store/3hwjvqdypv6pf3h0dh32sk44p4mbr15a-wayland-protocols-1.45/share/wayland-protocols
```

After (/nix/store/jmxx8nxsjv03r1kygpcly6zawcrmzmij-wine-10.0.drv):
```
-rpath /nix/store/lbyky5j7x5qfkwv5hy52aykxj8vnblb9-gcc-14.3.0-lib/lib
-rpath /nix/store/9fj9gngsnd1v37n1xqbwg07ishagkc3b-libpulseaudio-17.0/lib/pulseaudio
-rpath /nix/store/f7bhrnrb7vjafm1knhlpd45rvy6iirf8-wayland-protocols-1.45/share/wayland-protocols
```
