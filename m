From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Tue, 22 Sep 2026 09:44:46 +0000
Message-ID: <539283.rc4070314060@nixpkgs.nixlore.dev>
In-Reply-To: <539283.patch.1eed78e6a8c0@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev> <539283.patch.1eed78e6a8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#discussion_r4070314060
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkl-gnulibs/test/test.c b/pkgs/by-name/mk/mkl-gnulibs/test/test.c

```suggestion
    assert(dlopen("libiomp5.so", RTLD_NOLOAD | RTLD_LAZY) == NULL);
```

If neither `RTLD_LAZY` or `RTLD_NOW` is set, it'll always return `NULL` with `invalid mode for dlopen()` iiuc
