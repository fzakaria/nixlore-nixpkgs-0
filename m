From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: set soname to libsqlite3.so.0
Date: Wed, 18 Nov 2026 20:54:41 +0000
Message-ID: <573565.c6991361351@nixpkgs.nixlore.dev>
In-Reply-To: <573565@nixpkgs.nixlore.dev>
References: <573565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573565#issuecomment-6991361351
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does Debian also set up a link with the real version number?

Not on Ubuntu, at least: **EDIT: I guess it depends on what you mean by real version number...**

```
❯ ldconfig -p | grep sqlite
        libsqlite3.so.0 (libc6,x86-64) => /lib/x86_64-linux-gnu/libsqlite3.so.0
        libsqlite3.so (libc6,x86-64) => /lib/x86_64-linux-gnu/libsqlite3.so

❯ realpath /lib/x86_64-linux-gnu/libsqlite3.so.0
/usr/lib/x86_64-linux-gnu/libsqlite3.so.0.8.6

❯ patchelf --print-soname /usr/lib/x86_64-linux-gnu/libsqlite3.so.0.8.6
libsqlite3.so.0
```

The `0.8.6` hasn't changed in ages for SQLite.
