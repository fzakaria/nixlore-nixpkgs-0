From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] suwayomi-server: refactor + 2.1.1867 -> 2.4.2373; suwayomi-webui: init at 20260929.01
Date: Sun, 06 Sep 2026 02:49:03 +0000
Message-ID: <560397.c5556448061@nixpkgs.nixlore.dev>
In-Reply-To: <560397@nixpkgs.nixlore.dev>
References: <560397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560397#issuecomment-5556448061
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @mr-bo-jangles if you know how to fix the linking issue with libcef.so with the updated package, I tried applying your patch but it resulted in a crash:
```
vm-test-run-suwayomi-server-with-auth> machine # [   43.767522] systemd-coredump[1049]: Removed old coredump core.jcef_helper.997.b489e540e37141db989d4f2f30796c58.1045.1788662368000000.zst.
vm-test-run-suwayomi-server-with-auth> machine # [   43.770546] systemd-coredump[1048]: Removed old coredump core.jcef_helper.997.b489e540e37141db989d4f2f30796c58.1044.1788662368000000.zst.
vm-test-run-suwayomi-server-with-auth> machine # [   43.951298] systemd-coredump[1049]: Process 1044 (jcef_helper) of user 997 dumped core.
vm-test-run-suwayomi-server-with-auth> machine #
vm-test-run-suwayomi-server-with-auth> machine # Module libbrotlicommon.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libgraphite2.so.3 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libdatrie.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libbrotlidec.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libbz2.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libgmp.so.10 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libnettle.so.8 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libhogweed.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libtasn1.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libunistring.so.5 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libidn2.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libp11-kit.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libssp.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXi.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libharfbuzz.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libthai.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libfribidi.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libxcb-shm.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libxcb-render.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libfreetype.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libfontconfig.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libpng16.so.16 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXdmcp.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXau.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libdrm.so.2 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXrender.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libz.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libgnutls.so.30 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libavahi-client.so.3 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libavahi-common.so.3 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libselinux.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libplc4.so without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libplds4.so without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libffi.so.8 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libpcre2-8.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libasound.so.2 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libpango-1.0.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libxkbcommon.so.0 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libxcb.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libexpat.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libgbm.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXrandr.so.2 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXfixes.so.3 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXext.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXdamage.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libXcomposite.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libX11.so.6 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libcups.so.2 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libsmime3.so without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libnssutil3.so without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libnss3.so without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libnspr4.so without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module libgcc_s.so.1 without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Module jcef_helper without build-id.
vm-test-run-suwayomi-server-with-auth> machine # Stack trace of thread 1044:
vm-test-run-suwayomi-server-with-auth> machine # #0  0x000075b17035592b pkey_alloc (libc.so.6 + 0x12592b)
vm-test-run-suwayomi-server-with-auth> machine # #1  0x000075b179f12c7f n/a (libcef.so + 0x9aacc7f)
vm-test-run-suwayomi-server-with-auth> machine # #2  0x000075b17730f1ba n/a (libcef.so + 0x6ea91ba)
vm-test-run-suwayomi-server-with-auth> machine # #3  0x000075b17730d5da n/a (libcef.so + 0x6ea75da)
vm-test-run-suwayomi-server-with-auth> machine # #4  0x000075b17730d8f3 n/a (libcef.so + 0x6ea78f3)
vm-test-run-suwayomi-server-with-auth> machine # #5  0x000075b173232798 n/a (libcef.so + 0x2dcc798)
vm-test-run-suwayomi-server-with-auth> machine # #6  0x000075b173219577 n/a (libcef.so + 0x2db3577)
vm-test-run-suwayomi-server-with-auth> machine # #7  0x000075b17314e6a4 cef_execute_process (libcef.so + 0x2ce86a4)
vm-test-run-suwayomi-server-with-auth> machine # #8  0x00005d1bd6271db9 n/a (jcef_helper + 0x2fdb9)
vm-test-run-suwayomi-server-with-auth> machine # #9  0x00005d1bd6260c0e main (jcef_helper + 0x1ec0e)
vm-test-run-suwayomi-server-with-auth> machine # #10 0x000075b17025b285 __libc_start_call_main (libc.so.6 + 0x2b285)
vm-test-run-suwayomi-server-with-auth> machine # #11 0x000075b17025b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
vm-test-run-suwayomi-server-with-auth> machine # #12 0x00005d1bd6261145 _start (jcef_helper + 0x1f145)
``
