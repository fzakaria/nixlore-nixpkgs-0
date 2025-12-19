From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv-unwrapped versionCheckHook fails (darwin)
Date: Fri, 19 Dec 2025 17:13:39 +0000
Message-ID: <471058.c3675882514@nixpkgs.nixlore.dev>
In-Reply-To: <471058@nixpkgs.nixlore.dev>
References: <471058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471058#issuecomment-3675882514
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sandbox seems to be missing `(allow mach-lookup (global-name "com.apple.coreservices.launchservicesd"))`.

I was able to strip out the sandbox config from debug build logs (I have added the above `allow` line but commented it out):

mpv.sb
```
(version 1)
(deny default (with no-log))
(define TMPDIR (param "_GLOBAL_TMP_DIR"))
(deny default)
; Disallow creating setuid/setgid binaries, since that
; would allow breaking build user isolation.
(deny file-write-setugid)
; Allow forking.
(allow process-fork)
; Allow reading system information like #CPUs, etc.
(allow sysctl-read)
; Allow POSIX semaphores and shared memory.
(allow ipc-posix*)
; Allow SYSV semaphores and shared memory.
(allow ipc-sysv*)
; Allow socket creation.
(allow system-socket)
; Allow sending signals within the sandbox.
(allow signal (target same-sandbox))
; Allow getpwuid.
(allow mach-lookup (global-name "com.apple.system.opendirectoryd.libinfo"))
; (allow mach-lookup (global-name "com.apple.coreservices.launchservicesd"))

; Access to /tmp and the build directory.
; The network-outbound/network-inbound ones are for unix domain sockets, which
; we allow access to in TMPDIR (but if we allow them more broadly, you could in
; theory escape the sandbox)
(allow file* process-exec network-outbound network-inbound
       (literal "/tmp")
       (subpath TMPDIR)
       (subpath (param "_NIX_BUILD_TOP")))
; Some packages like to read the system version.
(allow file-read*
       (literal "/System/Library/CoreServices/SystemVersion.plist")
       (literal "/System/Library/CoreServices/SystemVersionCompat.plist"))
; Without this line clang cannot write to /dev/null, breaking some configure tests.
(allow file-read-metadata (literal "/dev"))
; Many packages like to do local networking in their test suites, but let's only
; allow it if the package explicitly asks for it.
(if (param "_ALLOW_LOCAL_NETWORKING")
    (begin
      (allow network* (remote ip "localhost:*"))
      (allow network-inbound (local ip "*:*")) ; required to bind and listen
      ; Allow access to /etc/resolv.conf (which is a symlink to
      ; /private/var/run/resolv.conf).
      ; TODO: deduplicate with sandbox-network.sb
      (allow file-read-metadata
             (literal "/var")
             (literal "/etc")
             (literal "/etc/resolv.conf")
             (literal "/private/etc/resolv.conf"))
      (allow file-read*
             (literal "/private/var/run/resolv.conf"))
      ; Allow DNS lookups. This is even needed for localhost, which lots of tests rely on
      (allow file-read-metadata (literal "/etc/hosts"))
      (allow file-read*         (literal "/private/etc/hosts"))
      (allow network-outbound (remote unix-socket (path-literal "/private/var/run/mDNSResponder")))))
; Standard devices.
(allow file*
       (literal "/dev/null")
       (literal "/dev/random")
       (literal "/dev/stderr")
       (literal "/dev/stdin")
       (literal "/dev/stdout")
       (literal "/dev/tty")
       (literal "/dev/urandom")
       (literal "/dev/zero")
       (subpath "/dev/fd"))
; Allow pseudo-terminals.
(allow file*
       (literal "/dev/ptmx")
       (regex #"^/dev/pty[a-z]+")
       (regex #"^/dev/ttys[0-9]+"))
; Does nothing, but reduces build noise.
(allow file* (literal "/dev/dtracehelper"))
; Allow access to zoneinfo since libSystem needs it.
(allow file-read* (subpath "/usr/share/zoneinfo"))
(allow file-read* (subpath "/usr/share/locale"))
; This is mostly to get more specific log messages when builds try to
; access something in /etc or /var.
(allow file-read-metadata
       (literal "/etc")
       (literal "/var")
       (literal "/private/var/tmp"))
; This is used by /bin/sh on macOS 10.15 and later.
(allow file*
       (literal "/private/var/select/sh"))
; Allow Rosetta 2 to run x86_64 binaries on aarch64-darwin (and vice versa).
(allow file-read*
       (subpath "/Library/Apple/usr/libexec/oah")
       (subpath "/System/Library/Apple/usr/libexec/oah")
       (subpath "/System/Library/LaunchDaemons/com.apple.oahd.plist")
       (subpath "/Library/Apple/System/Library/LaunchDaemons/com.apple.oahd.plist"))
(allow file-read* file-write* process-exec
        (subpath "/nix/store/9rpv4s989sccwcc4wz4pq5y7875i02b4-mpv-0.40.0-dev")
  (subpath "/nix/store/j6gmibx14k99k083n7jpsk98s60yqk8l-mpv-0.40.0-doc")
  (subpath "/nix/store/8qkjx9x21r5zc878qy692zqjsqhlwam1-mpv-0.40.0-man")
  (subpath "/nix/store/iq7mr3dxkq09cg851dzhnlkvb34wcf4k-mpv-0.40.0")
)
(allow file-read* file-write* process-exec
   (subpath "/System/Library/Frameworks")
  (subpath "/System/Library/PrivateFrameworks")
   (literal "/bin/bash")
   (literal "/bin/sh")
     (literal "/dev/random")
 (literal "/dev/urandom")
        (literal "/dev/zero")
   (subpath "/nix/store")
  (subpath "/nix/store/02q7zi293n9yzyd76d0zarckq78qw9cs-uchardet-0.0.8-bin")
      (subpath "/nix/store/066b9pjmvvfg1vc78avslmgx646cfric-libx11-1.8.12-dev")
       (subpath "/nix/store/08s2qyzrg9hpdivryzanp4hc6cv9llg6-libresolv-91")
    (subpath "/nix/store/0q96yzjc3h6n0fskcp6kalixhhkrb35n-lcms2-2.17-dev")
  (subpath "/nix/store/0xympds8qr7n3zaich3gdvwmccbc8p74-libidn2-2.3.8")
   (literal "/nix/store/0y5xmdb7qfvimjwbq7ibg1xdgkgjwqng-no-broken-symlinks.sh")
   (subpath "/nix/store/0yiwq6rv4crhl3pbszvy0h9lmgsjdixp-shaderc-2025.3")
  (subpath "/nix/store/0zw14psa6nwb6nc5iypv5cpgrgj3fg69-zimg-3.0.6")
      (subpath "/nix/store/19zw2r9dl44wk3j5ncwsk743zr9fc584-bash-interactive-5.3p3")
  (subpath "/nix/store/1a05xixrdmk175drdln3w047x3dxfr7l-libcxx-19.1.2+apple-sdk-15.5")
    (subpath "/nix/store/1ff7zwsch7j5ryvrggs3z5w6qn4f9xh1-libdvdread-6.1.3")
        (subpath "/nix/store/1qq43lm5s0p656aq47xsidfg6kxw1xml-clang-wrapper-21.1.2")
    (subpath "/nix/store/1r5p3mwlq9m50yvcdaf64xdv7v5gq581-gnugrep-3.12")
    (subpath "/nix/store/1sjw5a4m3904rss6fv1ix9gj7m4j67la-cctools-binutils-darwin-wrapper-1010.6")
  (subpath "/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8")
   (subpath "/nix/store/203iva4g2rk3cp84rwisvzc1c68hkd09-expand-response-params")
  (subpath "/nix/store/24glrad292rjx8kpm11vpq4vypsmg1d6-libdeflate-1.25")
 (subpath "/nix/store/250yrd0fsij8xzxrddki8c09789l1lp8-swift-5.10.1-lib")
        (subpath "/nix/store/2cmpxhlznqq6hw33lk47d2hv45hr2af7-zlib-1.3.1")
      (subpath "/nix/store/2p52qf7y9wzpmyz7ciby3rbx74b27f7x-libogg-1.3.6")
    (subpath "/nix/store/2rkb8g8p96w0p2gi66ycdfksyha6wdlx-locale-118")
      (subpath "/nix/store/2sjix3pdlcd3vhxyc6y7fkd01h99kcvp-libxdmcp-1.1.5")
  (subpath "/nix/store/2zjnhkmiaq9wfd02cvx65sz4z12wnc8q-gnu-config-2024-01-01")
   (subpath "/nix/store/3cqxjnil2vb4nz4i0kwmrncgpx06v1ar-xz-5.8.1-bin")
    (subpath "/nix/store/3fmfcckwb9wdh89bz7ikx1c6d5dplk8y-meson-1.9.1")
     (subpath "/nix/store/3fnsj3kg34s9rbisidsh7rpr8b9zh3z2-fribidi-1.0.16")
  (subpath "/nix/store/3q0facdwp42jawa24zd01kp9wf49g7xd-llvm-21.1.2")
     (subpath "/nix/store/3z54dgks2mz3dhwddj158sdibll8xmq5-openssl-3.6.0")
   (subpath "/nix/store/42ss3bpyiy9iv52nq8pwf2gxsnflr35h-libxcb-1.17.0")
   (subpath "/nix/store/4b6n77mpwmgc4w1mjyjczx1n0li9xsin-ocl-icd-2.3.4")
   (subpath "/nix/store/4c7z9cddv6j3g4333asw7ri0hd0ldvyl-openjpeg-2.5.4")
  (subpath "/nix/store/4f66knfx6sx2id20c0fm10ai0prr3fj7-libwebp-1.6.0")
   (subpath "/nix/store/4flcwhip2ak9z8gf9xnnsfnzkcsmpf7s-libcaca-0.99.beta20")
     (subpath "/nix/store/4h18f2xp53m7abl2z4dcnvh48gjncrrg-nettle-3.10.2")
   (subpath "/nix/store/4iyg64p917wzvmr00jmvijm5lkhb5ra5-ffmpeg-8.0-lib")
  (subpath "/nix/store/54bfc2vvbm48glbnbxr5vpn8475y9nj2-mpg123-1.33.3")
   (subpath "/nix/store/5cmcja2angkfqgklkmildmynhfml4f9g-cctools-binutils-darwin-wrapper-1010.6")
  (literal "/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh")
    (subpath "/nix/store/62fya8d0hn7ddz6c0rj57f6h7wszvsi1-libssh-0.11.3")
   (subpath "/nix/store/643jwsfhc0cvk63yxj177zijsyjxd0di-vulkan-headers-1.4.328.0")
        (subpath "/nix/store/69pxcqvnlmdwmd8v2x0nld0iw354nc11-gettext-0.25.1")
  (subpath "/nix/store/6d5xaz9kg8xkj8qxbl8a22pi28zgjzrg-libass-0.17.4-dev")
       (subpath "/nix/store/6v8b8wzfr3nbwa49jg5gl48x2nadwm35-brotli-1.1.0-dev")
        (subpath "/nix/store/6wszqajc04kjks1d8nwpws3wjhjr5g4z-libxau-1.0.12")
   (subpath "/nix/store/6y79vrqachzns4pgl8r0j04b7g33hl52-ninja-1.13.1")
    (subpath "/nix/store/704zqpzz8x2i7sw6694m17c1hk2vpslk-openmp-21.1.2")
   (subpath "/nix/store/75ccqbsi0a8mwzwb9c01q23ki849yxvg-libmpg123-1.33.3")
        (subpath "/nix/store/78ff8mdqy6nn7946czqrws2j9xjqrczg-version-check-hook")
      (subpath "/nix/store/7j7w9q0hb0nyy2dmx4zzcszf44snwznx-dejavu-fonts-minimal-2.37")
       (subpath "/nix/store/7lyx6px91wm2yybqxf4q8xyh4bqy1g9g-gnutar-1.35")
     (subpath "/nix/store/7s3w4aaihzjvsb6zcbw1www5rbxpaa05-shaderc-2025.3-dev")
      (literal "/nix/store/85clx3b0xkdf58jn161iy80y5223ilbi-compress-man-pages.sh")
   (subpath "/nix/store/8fi7phwxz50kbwis091i51a9j3zx0y5x-swift-5.10.1-dev")
        (subpath "/nix/store/8lf0n8bw63148z784a2285rh52cclq5m-graphite2-1.3.14")
        (subpath "/nix/store/8nb94z09w3asvaaaqvhchhhgly7bbik0-freetype-2.13.3")
 (subpath "/nix/store/8pdxldp0i9xlglkkiry84nk1zpsng4g0-sigtool-0.1.3")
   (subpath "/nix/store/8y25k6nd58hy06lpb57wmxqyj7nii9la-giflib-5.2.2")
    (subpath "/nix/store/95qhv8g5p9fs979fh0dr9f29kq3rlf7z-libarchive-3.8.2-lib")
    (subpath "/nix/store/961f83sy442zhl1sshzlj0s1s7z3ihg3-uchardet-0.0.8-dev")
      (subpath "/nix/store/9cmq42r6756j8pdw5x3d81maqr8gvx3q-clang-21.1.2-lib")
        (subpath "/nix/store/9hdi31rz65hjf73629yamhqny9cckrrg-lcms2-2.17")
      (subpath "/nix/store/9iwgds49ym02y0s5ijnivz2knawc72ck-libunistring-1.4.1")
      (subpath "/nix/store/9kdxljsbb5yxzy5a41bl7x7p281kcq5f-update-autotools-gnu-config-scripts-hook")
        (subpath "/nix/store/9kffgbvhza212ishsam4p8wklh92ih9v-libiconv-109.100.2")
      (subpath "/nix/store/9lm26pvh3qa7hjzyd18kk3365jr93r5l-lerc-4.0.0")
      (subpath "/nix/store/9p1a8lszl5i2wgaziihjxgxvjqw3vdjl-mailcap-2.1.54")
  (subpath "/nix/store/9sqgz4pwsv1ajqi0i88wrn213xlljxc3-expand-response-params")
  (subpath "/nix/store/9vnpncyg3iffkfrjiqyhyy024791yn7s-gdbm-1.26-lib")
   (subpath "/nix/store/9ynr0h42dqpyxhwbd3jhdws5hi9ngshh-libvdpau-1.5")
    (subpath "/nix/store/a4nc6j0cz3zxr12f959bnsgg6w1yqj61-libaom-3.12.1")
   (subpath "/nix/store/a5ybsxyliwbay8lxx4994xinr2jw079z-sdl2-compat-2.32.58")
     (subpath "/nix/store/adj6xxjnxpay59f4lzamzwphbqi9haib-uchardet-0.0.8")
  (subpath "/nix/store/b5b2qkg6v5fzj9zw72d6qqlc2zgq2l0p-rubberband-4.0.0")
        (subpath "/nix/store/b67fzvfjkrib7zy14mcq1fb6n3rrb3hk-ed-1.22.2")
       (subpath "/nix/store/bc9nvjzr9bc3bras5gawzm8gdqapsd35-findutils-4.10.0")
        (subpath "/nix/store/bffz5h9mi6z7n83rllpyz3f09gd3msmc-patch-2.8")
       (subpath "/nix/store/bfpwycdr67rkb1fyj7damfc3dmc90hmr-libtheora-1.2.0")
 (subpath "/nix/store/bq8ak04f6qy5xbwwn8kg788zxv7y577b-libxml2-2.15.1")
  (subpath "/nix/store/brw7drs45687d0rr2zx3m9ccc4vnv0v2-libvmaf-3.0.0")
   (subpath "/nix/store/bw75bk4zr241qwvvirzp3s1fsh2afa7w-die-hook")
        (literal "/nix/store/c3a8nnznbrk8il86lf33b3axdbrxlz1r-clipboard-wayland-prevent-hung-up-fd.patch")
      (subpath "/nix/store/casiwvlxq2xb247rj5lxjbyqfjx93fpn-make-binary-wrapper-hook")
        (subpath "/nix/store/cfrr8xgjpza4nsa46mjgl41zddc5xlf2-ncurses-6.5-dev")
 (literal "/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh")
  (literal "/nix/store/cmzya9irvxzlkh7lfy6i82gbp0saxqj3-multiple-outputs.sh")
     (literal "/nix/store/cv1d7p48379km6a85h4zp6kr86brh32q-audit-tmpdir.sh")
 (subpath "/nix/store/cv7wmmrbf07h4laz3r4laj1qga57i7bq-gzip-1.14")
       (subpath "/nix/store/d1rba636f09348kc0mlcmyg2d3vw1ivn-lua5.2-luasocket-3.1.0-1")
        (subpath "/nix/store/d4i3flz9v2imkff0xn2g4dh2pwi1b6cv-swift-5.10.1")
    (subpath "/nix/store/d67s7bvqraab6jfv4jhmyn2marn40560-librist-0.2.11")
  (subpath "/nix/store/dbf1zj8ci5r22rhywzgmyvj5yp5lygcn-glslang-16.0.0")
  (subpath "/nix/store/dd6flb6i3859cfkpkc9ymswv62n95ncq-shaderc-2025.3-lib")
      (subpath "/nix/store/dfjhk9hdzfwb5jvhsya30lk1ipz92jr9-sqlite-3.50.4")
   (subpath "/nix/store/dgbrr9aizkr6qbsfc70yf3isyc663var-libpng-apng-1.6.50")
      (subpath "/nix/store/dmcj85h8wx2ybjn5wzlj1z8d6k0v4cha-x265-4.1")
        (subpath "/nix/store/dnjd7b7v5vyd8g152ziivp2jaz56bb5l-stdenv-darwin")
   (subpath "/nix/store/dxjr5xvsmfbvjdbq0i3wr5rckiprrhh9-gnutls-3.8.10")
   (subpath "/nix/store/facmjllxgzsbxvrgfyj8y7d1faqjfh9c-vulkan-loader-1.4.328.0-dev")
     (subpath "/nix/store/fc255rbhmgwwa1r6aibk4iq8vg7wrf1h-cjson-1.7.19")
    (subpath "/nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1")
     (literal "/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh")
   (subpath "/nix/store/g1fzld0hk6iwzrsnwqxa87hss37n0par-brotli-1.1.0-lib")
        (subpath "/nix/store/g27abgjk9wn37bwn3x1xpllgii3869pa-libsndfile-1.2.2")
        (subpath "/nix/store/g49d7x8j9h3n3n1l49x6355421v8iz6w-libutil-72")
      (subpath "/nix/store/g6ngsiym8700ln5m39vdzyn6452x4v0l-flac-1.5.0")
      (subpath "/nix/store/g6nv7vr54540x40ycdx15kqd7kn4akg0-openal-soft-1.24.3")
      (subpath "/nix/store/gacc96mq4z7b4aam7sgczp6zgs00ly60-lua-5.2.4-env")
   (subpath "/nix/store/gxrdpzry4y130k2ah641y0q22rs8fgja-speex-1.2.1")
     (subpath "/nix/store/hb7jfc0gz9mkapj13fzh16lz8815hgwy-libtasn1-4.20.0")
 (subpath "/nix/store/hhwzy2rakpfbibwa4z8jkbdfpz069vwx-swift-driver-5.10.1")
     (subpath "/nix/store/himpsafkr92afwx35m02cfqqkayjp7ab-gnumake-4.4.1")
   (subpath "/nix/store/hlnxdhm3mszqqdrap0dfnkdgkxh7h83g-libarchive-3.8.2-dev")
    (subpath "/nix/store/hygaaqwk9ylklp0ybwppqhw75nz8ya41-pkg-config-wrapper-0.29.2")
       (subpath "/nix/store/i35391v6khzmvzqz74n27fvy4mj33v3y-libxcrypt-4.5.2")
 (subpath "/nix/store/i8xqlmxskym7gx8q9w6rpd1rbv9h4j3s-ncurses-6.5")
     (subpath "/nix/store/ibxx1pr2ydflf057py41q25qvb48jcan-fontconfig-2.17.1-lib")
   (subpath "/nix/store/iir313abqfawjr149qgp5x0q698gmzjw-compiler-rt-libc-21.1.2")
 (subpath "/nix/store/im3q567q5pnhh7hxj7hd2cwikcvpn05p-x264-0-unstable-2025-01-03-lib")
  (subpath "/nix/store/ipgh18959gxm39fhy7b9db4cn6vl0p0j-gnused-4.9")
      (subpath "/nix/store/iqgk7zh8q318wj75w7sc4cp4ixa39fx1-libcaca-0.99.beta20-bin")
 (subpath "/nix/store/isrb9vss34yf7l0msds8pficd8v6k3kp-ncurses-6.5-man")
 (subpath "/nix/store/j1wgx0pjgmgvmnsf4yhp91hn0pbw6ks5-harfbuzz-12.1.0")
 (subpath "/nix/store/j2ln7mdfjvxkyi8a06k8whfgxzfzc49l-libx11-1.8.12")
   (subpath "/nix/store/jign01jmhlvflh4rid62rfk9q5msiy7k-libedit-20251016-3.1")
    (subpath "/nix/store/jiq814zqz34rzxlahxjykwzd7kaykrw8-python3.13-docutils-0.21.2")
      (subpath "/nix/store/jjv1bdsslqiy3fgrfwkp9y3c4c6r8q3f-libdovi-3.3.1")
   (subpath "/nix/store/js4iznnjf19qy3m5nihaz9x6ill5128a-lua-5.2.4")
       (subpath "/nix/store/jyvmf1chk3kv6cbz2s9qy257grkci934-mbedtls-3.6.5")
   (literal "/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh")
    (subpath "/nix/store/kjvfjf1zy1k21l7cjrznddxjvwm880qa-sdl3-3.2.26-lib")
 (subpath "/nix/store/km55d1m2ciyfwi2q23b0zhr0ajj6mvfa-xar-minimal-501-lib")
     (subpath "/nix/store/kpqhxkflxh03gimasz74vvmmf16ai0zd-libiconv-1.18")
   (subpath "/nix/store/kqh3yg547yj58rp43hj8nz3i6xg9rcsg-soxr-0.1.3")
      (subpath "/nix/store/kzcggasqpw10inxq8kqsv7w3khf33090-zstd-1.5.7")
      (subpath "/nix/store/l1jqd23k86y8nvnn26mam6xh38glwlmz-libvdpau-1.5-dev")
        (subpath "/nix/store/l5krh7wlsf0y16j4ps736ic7qy9zsdg4-libjpeg-turbo-3.1.2")
     (literal "/nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh")
        (subpath "/nix/store/lb7mz349az4l6dixcizj2pdngxghnzik-gmp-with-cxx-6.3.0")
      (subpath "/nix/store/ld524chs7xv5rb5v4x3vgq8g7aqg324d-llvm-21.1.2-lib")
 (subpath "/nix/store/ljq55ijv2c85fi0ksxyds79lnx8dhbxq-shaderc-2025.3-bin")
      (subpath "/nix/store/llgxvlja8a5brj869vmbg97cln8pwxib-libxext-1.3.6")
   (subpath "/nix/store/lmvr3707jh523597vq6daaaxm2w4bdnm-ffmpeg-8.0-dev")
  (subpath "/nix/store/lwzl53k9fpjrg8s9cfhm7028l9q3h3nk-libplacebo-7.351.0")
      (subpath "/nix/store/m0p080icn440zrqwcp11xq5whinnwd3q-add-driver-runpath")
      (subpath "/nix/store/mcxli9wc64k3iscvnxjk8ix1yk5ff3pq-fontconfig-2.17.1")
       (subpath "/nix/store/mrfczvf5igyrnb5p9mm2afx6r97limla-vid.stab-1.1.1-unstable-2025-08-21")
      (subpath "/nix/store/mv4n2jza1wihra9sdvgffhn5fiqcq6sp-p11-kit-0.25.10")
 (subpath "/nix/store/myafb0mlvrhq5jkxgpvsviq4pml3qs8d-srt-1.5.4")
       (subpath "/nix/store/myxph1a1mwr8ss0lg653gg9vxkslv3x2-imlib2-1.12.5")
   (subpath "/nix/store/n368la86jw5jwr2nlwxlzzlsjprdmcr1-libarchive-3.8.2")
        (subpath "/nix/store/n51niynkjgr44cbz64f1id81cmn7l6va-svt-av1-3.1.2")
   (subpath "/nix/store/n6p9lh1gh645h9ac66iqmpcb0lb1j4mr-libwebp-1.6.0")
   (subpath "/nix/store/nc3897vgn77la7c073k7srpzg69xz4jf-dav1d-1.5.2")
     (subpath "/nix/store/nmphg2wj8almcssbm8wgzd34q0bmv4c2-compiler-rt-libc-21.1.2-dev")
     (subpath "/nix/store/nmz82xhrw7aqzqnlknjiwi8241h4v45a-zimg-3.0.6-dev")
  (subpath "/nix/store/np4ghcpm4xc50iyz1dch25zhnw83mxx2-pkg-config-0.29.2")
       (subpath "/nix/store/npzkc6q10x37mb969v8c19klfsghb70l-apple-sdk-14.4")
  (subpath "/nix/store/nr8kfkw61zh2g9skw5g5i7p7019ygzjp-bzip2-1.0.8-dev")
 (subpath "/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12")
 (subpath "/nix/store/nrrvblhsinfighjdvgxsb8nignvd2zdd-bzip2-1.0.8-bin")
 (subpath "/nix/store/p0k9r5h8qs7220xdbdihhfgzwjcly70x-bash-5.3p3")
      (subpath "/nix/store/p24d4dnp0grx05nwx3df5swckbc2ac1w-dns-root-data-2025-04-14")
        (subpath "/nix/store/p370zlhrhvg67aizys1hfqcr6p06r7w9-readline-8.3p1")
  (literal "/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh")
      (literal "/nix/store/pilsssjjdxvdphlg2h19p0bfx5q0jzkn-strip.sh")
        (subpath "/nix/store/pp5569n1wrz2zns29rxb37n317a0rsbd-zvbi-0.2.44")
     (subpath "/nix/store/pq1wnw6cy47fcnv5h4h6a9ajj17bv8g6-unbound-1.24.1-lib")
      (subpath "/nix/store/prcikkrybb0j153hs3zxxr68bnl93xnk-bash-interactive-5.3p3-dev")
      (subpath "/nix/store/pv0dvs23m4dzl8162vr8f2qqdip59a29-libopenmpt-0.8.3")
        (subpath "/nix/store/pvwacqb2a7a0a3xr6jhhgfgn075ghh70-cups-headers-2.4.14")
     (subpath "/nix/store/pwpw6izmg46ds7xib91gy6if86mvhifl-libjack2-1.9.22")
 (subpath "/nix/store/q46acypr37ii7srp8wyklfgdjchygm4l-libbluray-1.3.4")
 (subpath "/nix/store/q7xfbxcgxv7yjfmp0375rjmphv34frkm-lame-3.100-lib")
  (subpath "/nix/store/qc00wf43cv07fa69cg82jwyjll201078-libdvdcss-1.4.3")
 (subpath "/nix/store/qfjz4gcfdjq43575lv9k2j2g2w2iv4q8-ld64-954.16")
     (subpath "/nix/store/qi6gnavjkgnq06h70vlvbd4iy1kznr56-freetype-2.13.3-dev")
     (subpath "/nix/store/qj9cllx6jz7lhg2w459bgg89vlzdapx9-lcms2-2.17-bin")
  (subpath "/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2")
    (subpath "/nix/store/qkxnh5r8ihcmqagg6ixmffv8splnyxsf-diffutils-3.12")
  (subpath "/nix/store/qp21m02y7mwfa7xna8lzfmp1v5p0m2i0-xcbuild-0.1.1-unstable-2019-11-20")
       (subpath "/nix/store/qqgnrrsacp13sil10wkfbaq0fjkjp4ly-xcbuild-0.1.1-unstable-2019-11-20-xcrun")
 (literal "/nix/store/qxrbwgsv5gzk3knj01knp04a658ajxzg-clipboard-wayland-read-sent-data-on-hangup.patch")
        (subpath "/nix/store/r234nyvwp78anx0gk5d0iwxyg9nc3gvw-ld64-954.16-lib")
 (subpath "/nix/store/r9zx888xhipnlpzhf2839srilvprgdj8-cctools-1010.6-libtool")
  (subpath "/nix/store/rmmvxz4y9bj4mswxbzlhk75d2xz7c9bw-libvpx-1.15.2")
   (subpath "/nix/store/rvqq64z19lg08qg15ji3y1r7dvwgaqhv-libopus-1.5.2")
   (subpath "/nix/store/rx5dpxv89c0baqg30v8a6wqknqm8wcn3-mpdecimal-4.0.1")
 (subpath "/nix/store/s1qdgw08hh8l9mmsjrwh139j7xqmlihn-tzdata-2025b")
    (subpath "/nix/store/s6kgda4wzpzn6z33k7anjz546xq14p1v-ffmpeg-8.0-data")
 (subpath "/nix/store/s82vpbg467vmlcjf5yb3zq7qa390pprf-libSystem-B")
     (subpath "/nix/store/sg2s1w8hs4hdy0gnkwas2nknsdkdysw1-libdvdnav-6.1.1")
 (subpath "/nix/store/sh5cg0v3wrkwsvmzsyxdckalqnddlw83-libsbuf-14.1.0")
  (literal "/nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh")
      (subpath "/nix/store/vaq48azvn7683ai6ljzfmyaja0n8dpnm-xorgproto-2024.1")
        (subpath "/nix/store/vaslk871v4x81iqgkw4wy8qmp9dph81b-libffi-40")
       (subpath "/nix/store/vba4hnv03z7l79j70w4lj35zswvj27mq-freefont-ttf-20120503")
   (subpath "/nix/store/vnbl1qdzv01l5067vnsddn9kajs8mpkd-libcaca-0.99.beta20-dev")
 (subpath "/nix/store/vsys5r4r4vq6bn5d2sj2dzl81xxzjxdm-expat-2.7.3")
     (literal "/nix/store/vv1269g9px2a9yqzcdqba3zdl3jsjccg-ffmpeg-8.patch")
  (subpath "/nix/store/vxzm7y92mnz0jqw9j1jwnqid3c9nw0hd-mujs-1.3.6")
      (subpath "/nix/store/vyrmvh1wn9s20r37n08nmcm69mn2aijg-swift-wrapper-5.10.1")
    (subpath "/nix/store/w319sclwnrnxl05fhj985p3ldajqgwcj-pcre2-10.46")
     (subpath "/nix/store/w4fswa20dwlcg6ck2akn00n0123hfiw5-libpng-apng-1.6.50-dev")
  (subpath "/nix/store/w5wjc54p5cgl4cr1mfkd3lisnaiszaq7-clang-21.1.2")
    (subpath "/nix/store/wdkxvcn1m2lsddr8q1qa4yzv2kkfy51d-libbs2b-3.1.0")
   (literal "/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh")
       (subpath "/nix/store/wk6hmvlw0d7xi36c1sy5lljakzwj0r3x-gawk-5.3.2")
      (subpath "/nix/store/wnirfkkvqjhc7hc414jrsg7fzfqlbmd1-libpthread-stubs-0.5")
    (subpath "/nix/store/wsvj9qyxca09z31f3ig7kmml4ah2ifmm-libvorbis-1.3.7")
 (subpath "/nix/store/wwhxjbysdz2nlzggimqwwf5jpmz3lq4g-libiconv-109.100.2-dev")
  (subpath "/nix/store/wwm8rsnhb3w96iw4jnq4vp9hh3sgs08g-ffmpeg-8.0")
      (subpath "/nix/store/wwr3m5ci0irhggfypwkvjrh9vv6qbdjk-source")
  (subpath "/nix/store/x27cqyk5gazfxk4s982y3sv1ss7d2z56-file-5.45")
       (subpath "/nix/store/x44b9w6516qypp7jcnmvsy49bpwv1p6h-libid3tag-0.16.3")
        (literal "/nix/store/x8c40nfigps493a07sdr2pm5s9j1cdc0-patch-shebangs.sh")
       (subpath "/nix/store/xa9fcilmkxzpfdqn4bb7biqcxl2qmxi7-libsbuf-14.1.0-dev")
      (subpath "/nix/store/xawjgnag4h8ayynyf2m74haq0ixqsf43-vulkan-loader-1.4.328.0")
 (subpath "/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9")
)
(allow file-read* file-write* process-exec
       (subpath "/nix/store/xfabybab2iw7hjg39w7szmr6sqj4kbg1-libtiff-4.7.1")
)
(allow file-read* file-write* process-exec
        (subpath "/nix/store/xkly4if0pl4jrpnwl66qq6hsa30jqism-ffmpeg-8.0-bin")
)
(allow file-read* file-write* process-exec
       (literal "/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh")
)
(allow file-read* file-write* process-exec
       (subpath "/nix/store/xyg94q1xphk88fvlnk79panlixlbgs2b-openmp-21.1.2-dev")
)
(allow file-read* file-write* process-exec
    (subpath "/nix/store/y0qkfk924kw7vifgxay6wc75b8a0m6m2-libevent-2.1.12")
)
(allow file-read* file-write* process-exec
      (subpath "/nix/store/y13ig7is413lhzsbs1njm0g80lxrv40d-xz-5.8.1")
)
(allow file-read* file-write* process-exec
     (subpath "/nix/store/y7sg8j6yxwkk4avmly7cbbamsy18gmdy-libsamplerate-0.2.2")
)
(allow file-read* file-write* process-exec
  (subpath "/nix/store/ydi7sxal9zz8f12l7zbm6hg21qygky8c-zlib-1.3.1-dev")
)
(allow file-read* file-write* process-exec
       (subpath "/nix/store/yffi1sp746xjzrj1vpfrriz03ry92f34-MoltenVK-1.4.0")
)
(allow file-read* file-write* process-exec
       (subpath "/nix/store/yi44mca7gaps25sin6qwvp26pqfa3kp7-cctools-binutils-darwin-1010.6")
)
(allow file-read* file-write* process-exec
       (subpath "/nix/store/yjrp55qn1ykjschb40sks6dvjxd0nv5q-bzip2-1.0.8")
)
(allow file-read* file-write* process-exec
  (subpath "/nix/store/yl967gbhczp96rnjb44mzsynjp4fwkig-brotli-1.1.0")
)
(allow file-read* file-write* process-exec
 (subpath "/nix/store/yzy8zgzd1mylyw9m3z8zjs9bgfka267v-openapv-0.2.0.4")
)
(allow file-read* file-write* process-exec
      (literal "/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh")
)
(allow file-read* file-write* process-exec
   (subpath "/nix/store/z7nvv4i2bj0qizr09ghp7wd4dj9n95r2-libresolv-91-dev")
)
(allow file-read* file-write* process-exec
     (subpath "/nix/store/z99r3kjs85i4hqp2cblr2pxim5gkhkzw-cctools-1010.6")
)
(allow file-read* file-write* process-exec
       (subpath "/nix/store/zzh5aw4bw2cpf4b76c5hqjwvkiw3h57s-libass-0.17.4")
)
(allow file-read* file-write* process-exec
        (subpath "/nix/var/nix/builds/nix-48123-1802566361")
)
(allow file-read* file-write* process-exec
 (subpath "/private/tmp")
)
(allow file-read* file-write* process-exec
     (subpath "/private/var/tmp")
)
(allow file-read* file-write* process-exec
 (subpath "/usr/lib")
)
(allow file-read* file-write* process-exec
)
(allow file-read* file-write* process-exec
)
(allow file-read*
    (literal "/")
   (literal "/System")
     (literal "/System/Library")
     (literal "/bin")
        (literal "/dev")
        (literal "/nix")
        (literal "/nix/store")
  (literal "/nix/var")
    (literal "/nix/var/nix")
        (literal "/nix/var/nix/builds")
 (literal "/private")
    (literal "/private/var")
        (literal "/usr")
        (literal "/usr/lib")
    (literal "/usr/lib/system")
)
```
and run it by passing a few parameters:
```bash
#!/usr/bin/env bash

set -Eeuf -o pipefail
set -x

main() {
  sandbox-exec \
    -D _GLOBAL_TMP_DIR="${TMPDIR}" \
    -D _NIX_BUILD_TOP="${TMPDIR}" \
    -f mpv.sb \
    /nix/store/iq7mr3dxkq09cg851dzhnlkvb34wcf4k-mpv-0.40.0/Applications/mpv.app/Contents/MacOS/mpv --version
}
main "$@"
```
Using this, I get the expected abort message:
```console
$ ./sandbox.sh
+ main
+ sandbox-exec -D _GLOBAL_TMP_DIR=/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/ -D _NIX_BUILD_TOP=/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/ -f mpv.sb /nix/store/iq7mr3dxkq09cg851dzhnlkvb34wcf4k-mpv-0.40.0/Applications/mpv.app/Contents/MacOS/mpv --version
./sandbox.sh: line 6: 89497 Abort trap: 6              sandbox-exec -D _GLOBAL_TMP_DIR="${TMPDIR}" -D _NIX_BUILD_TOP="${TMPDIR}" -f mpv.sb /nix/store/iq7mr3dxkq09cg851dzhnlkvb34wcf4k-mpv-0.40.0/Applications/mpv.app/Contents/MacOS/mpv --version
```
Changing nothing other than uncommenting that `allow`:
```
$ ./sandbox.sh
+ main
+ sandbox-exec -D _GLOBAL_TMP_DIR=/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/ -D _NIX_BUILD_TOP=/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/ -f mpv.sb /nix/store/iq7mr3dxkq09cg851dzhnlkvb34wcf4k-mpv-0.40.0/Applications/mpv.app/Contents/MacOS/mpv --version
mpv v0.40.0 Copyright © 2000-2025 mpv/MPlayer/mplayer2 projects
 built on Jan  1 1980 00:00:00
libplacebo version: v7.351.0
FFmpeg version: 8.0
FFmpeg library versions:
   libavcodec      62.11.100
   libavdevice     62.1.100
   libavfilter     11.4.100
   libavformat     62.3.100
   libavutil       60.8.100
   libswresample   6.1.100
   libswscale      9.1.100
```
Unfortunately I don't see any other matches for the string `launchservicesd` in all of nixpkgs, but it looks like adding this line to either `sandboxProfile` (or maybe `propagatedSandboxProfile`?) allows this to build with `--option sandbox relaxed`.

@NixOS/darwin-maintainers can you please take a look at my linked PR to see if this is the optimal way to resolve this? It kind of seems like a shame to have to build with a relaxed sandbox just to pass the version check.
