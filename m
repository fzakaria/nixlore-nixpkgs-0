From: "maksi-mov" <maksi-mov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/onlyoffice:_`services.onlyoffice.enableExampleServer`?= =?utf-8?q?_option_has_no_effect_=E2=80=93_example_server_missing?=
Date: Wed, 06 Aug 2025 17:01:32 +0000
Message-ID: <431301.c3160911808@nixpkgs.nixlore.dev>
In-Reply-To: <431301@nixpkgs.nixlore.dev>
References: <431301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431301#issuecomment-3160911808
X-GitHub-Login: maksi-mov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that `/var/www/onlyoffice/documentserver-example/example` is an executable binary from the APT package, which built against Debian Squeeze.

I believe the source code for the example is available here: https://github.com/ONLYOFFICE/document-server-integration, and it could be adapted for NixOS.

Source code for example server available at https://api.onlyoffice.com/samples/docs/docs-api/language-specific-examples/.

```sh
file /var/www/onlyoffice/documentserver-example/example
#/var/www/onlyoffice/documentserver-example/example: ELF 64-bit LSB executable, x86-64, version 1 (GNU/Linux), dynamically linked, interpreter /lib64/ld-linux-x86-64.so.2, BuildID[sha1]=51f43f9ee66c65264fde49d1754df4fd48b386d6, for GNU/Linux 3.2.0, stripped

ldd  /var/www/onlyoffice/documentserver-example/example
#        linux-vdso.so.1 (0x00007ffde0183000)
#        libdl.so.2 => /lib/x86_64-linux-gnu/libdl.so.2 (0x00007a87dd28d000)
#        libstdc++.so.6 => /lib/x86_64-linux-gnu/libstdc++.so.6 (0x00007a87dd000000)
#        libm.so.6 => /lib/x86_64-linux-gnu/libm.so.6 (0x00007a87dcf17000)
#        libgcc_s.so.1 => /lib/x86_64-linux-gnu/libgcc_s.so.1 (0x00007a87dcee9000)
#        libpthread.so.0 => /lib/x86_64-linux-gnu/libpthread.so.0 (0x00007a87dd288000)
#        libc.so.6 => /lib/x86_64-linux-gnu/libc.so.6 (0x00007a87dcc00000)
#        /lib64/ld-linux-x86-64.so.2 (0x00007a87dd29b000
```
