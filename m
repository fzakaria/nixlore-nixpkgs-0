From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: fix in combination with __structuredAttrs
Date: Thu, 07 Aug 2025 17:46:59 +0000
Message-ID: <428430.c3165176612@nixpkgs.nixlore.dev>
In-Reply-To: <428430@nixpkgs.nixlore.dev>
References: <428430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428430#issuecomment-3165176612
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that the issue does not appear to be related to `__structuredAttrs` itself, but due the pre-existing precedence issue that was fixed here because the `__structuredAttrs` change would have made it worse.

I remember `pkgsStatic` for both postgresql and libpq only started to work when we enabled `structuredAttrs` - as a side effect of unknown reason. I think what happened is, that this bug worked in favor for this case - postgresql can't take `-static` in `NIX_CFLAGS_LINK`, it will then fail with:

```
       > /nix/store/0adymgz38j1xgca61fgg14lvaq0iwq1b-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: /nix/store/54m0dlvjd38xgj7sxzv9bpmfg39gpsgv-x86_64-unknown-linux-musl-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-musl/14.3.0/crtbeginT.o: relocation R_X86_64_32 against hidden symbol `__TMC_END__' can not be used when making a shared object
       > /nix/store/0adymgz38j1xgca61fgg14lvaq0iwq1b-x86_64-unknown-linux-musl-binutils-2.44/bin/x86_64-unknown-linux-musl-ld: failed to set dynamic section sizes: bad value
```

> I am investigating it but it could possibly take some time because postgresql builds a full LLVM.

Try `pkgsStatic.libpq`, which doesn't need LLVM - much quicker for me.
