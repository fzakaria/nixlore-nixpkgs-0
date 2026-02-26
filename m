From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Thu, 26 Feb 2026 22:39:12 +0000
Message-ID: <493934.c3969651280@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3969651280
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

idk if this is the root cause; but this seems broken:

```
$ nm -Du /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so | grep pam_
                 U pam_getenv
                 U pam_get_item
                 U pam_modutil_getpwnam
                 U pam_prompt
                 U pam_syslog
```

```
$ ldd /nix/store/cax4mci827xmsdi0sy0agd5jjlckw95y-util-linux-2.41.3-lastlog/lib/security/pam_lastlog2.so
        linux-vdso.so.1 (0x00007f4050cf3000)
        liblastlog2.so.2 => /nix/store/db6sbfmg9zb4g1v77kwpd4waq0ij55nd-util-linux-2.41.3-lib/lib/liblastlog2.so.2 (0x00007f4050cdf000)
        libsqlite3.so => /nix/store/whs07fdxlw22fi8b3jzd2z871dh41qx6-sqlite-3.51.2/lib/libsqlite3.so (0x00007f4050b43000)
        libc.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libc.so.6 (0x00007f4050800000)
        libm.so.6 => /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib/libm.so.6 (0x00007f4050a4b000)
        libz.so.1 => /nix/store/vl8jkqpr0l3fac3cxiy4nwc5paiww1lv-zlib-1.3.1/lib/libz.so.1 (0x00007f4050a2b000)
        /nix/store/l0l2ll1lmylczj1ihqn351af2kyp5x19-glibc-2.42-51/lib64/ld-linux-x86-64.so.2 (0x00007f4050cf5000)
```

seems `lastlog2` not linking against `libpam`  which is very suspicious. 
All other PAM modules on my system do link against `libpam`

I think this issue was hidden because 258.3 `pam` was a mandatory dependency and was always loaded into global address space; masking the issue but it was converted to a `dlopen()` dependency in 259

The problem is that the lastlog packaging seems broken. cc @LordGrimmauld
