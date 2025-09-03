From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk8_headless: build fix
Date: Wed, 03 Sep 2025 08:07:20 +0000
Message-ID: <439709.r3179448752@nixpkgs.nixlore.dev>
In-Reply-To: <439709@nixpkgs.nixlore.dev>
References: <439709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439709#pullrequestreview-3179448752
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks okay to me. The `.so` doesn't introduce any new runtime dependencies, I think.
```
[nix-shell:~/nixpkgs-wt-1]$ ldd /nix/store/h3b1w1696yfdzw4w98g5bzw36aqr8421-openjdk-headless-8u462-b08/lib/openjdk/jre/lib/amd64/libawt.so
        linux-vdso.so.1 (0x00007fe98f1c3000)
        libjvm.so => /nix/store/skfljrhfvr1b6drg3kw1h9m8528fmvz0-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/server/libjvm.so (0x00007fe98e200000)
        libm.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libm.so.6 (0x00007fe98e118000)
        libdl.so.2 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libdl.so.2 (0x00007fe98f0d1000)
        libjava.so => /nix/store/skfljrhfvr1b6drg3kw1h9m8528fmvz0-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/libjava.so (0x00007fe98f09f000)
        libc.so.6 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libc.so.6 (0x00007fe98de00000)
        libstdc++.so.6 => /nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib/libstdc++.so.6 (0x00007fe98da00000)
        libpthread.so.0 => /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib/libpthread.so.0 (0x00007fe98f098000)
        /nix/store/8p33is69mjdw3bi1wmi8v2zpsxir8nwd-glibc-2.40-66/lib64/ld-linux-x86-64.so.2 (0x00007fe98f1c5000)
        libverify.so => /nix/store/skfljrhfvr1b6drg3kw1h9m8528fmvz0-openjdk-headless-8u462-b08-jre/lib/openjdk/jre/lib/amd64/libverify.so (0x00007fe98f085000)
        libgcc_s.so.1 => /nix/store/ysdkxvcvy2sy36sqigkyqanixm76z2xh-gcc-14.3.0-lib/lib/libgcc_s.so.1 (0x00007fe98e0ea000)
```

Reviewed-by: FliegendeWurst <FliegendeWurst@users.noreply.github.com>
