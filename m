From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeebsd: Fix cross compilation
Date: Tue, 28 Oct 2025 16:30:53 +0000
Message-ID: <456250.c3457402228@nixpkgs.nixlore.dev>
In-Reply-To: <456250@nixpkgs.nixlore.dev>
References: <456250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456250#issuecomment-3457402228
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that unknown-attributes warning could be disabled, I am continuing on with this warning disabled in libthr

Ah OK, so I also hit the same problem in rtld-elf too

```
--- rtld.o ---
rtld.c:333:17: error: unknown attribute '__nonstring__' ignored [-Werror,-Wunknown-attributes]
  333 |         __attribute__((__nonstring__)) static const char rtld_utrace_sig[RTLD_UTRACE_SIG_SZ] = RTLD_UTRACE_SIG;
      |                        ^~~~~~~~~~~~~
```

I will also try disabling this warning and continuing on, see how far I get
