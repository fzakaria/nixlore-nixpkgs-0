From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgsql-tools: 2.1.0 -> 3.7.4
Date: Sat, 17 Oct 2026 01:48:06 +0000
Message-ID: <575069.c6228135505@nixpkgs.nixlore.dev>
In-Reply-To: <575069@nixpkgs.nixlore.dev>
References: <575069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575069#issuecomment-6228135505
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 vendored binary `libssl`
```console
$ find pgsqltoolsservice -name "libssl*"
pgsqltoolsservice/_internal/libssl.so.3
pgsqltoolsservice/_internal/psycopg_binary.libs/libssl-11ac059b.so.3
pgsqltoolsservice/_internal/libssl-11ac059b.so.3
```

Different versions:
```console
$ find pgsqltoolsservice -name "libssl*" | xargs nm -D | grep -o '@OPENSSL_.*' | sort -u
@OPENSSL_3.0.0
@OPENSSL_3.0.3
@OPENSSL_3.2.0
@OPENSSL_3.3.0
@OPENSSL_3.4.0
```
