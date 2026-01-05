From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gettext: fix cygwin build
Date: Mon, 05 Jan 2026 21:31:51 +0000
Message-ID: <476288.c3712157652@nixpkgs.nixlore.dev>
In-Reply-To: <476288@nixpkgs.nixlore.dev>
References: <476288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476288#issuecomment-3712157652
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could also do the same thing I did in `hello`:

```
  # lib/string.h:754:20: error: expected declaration specifiers or '...' before numeric constant
  # The embedded gnulib is currently broken on cygwin when fortify is enabled.
  # This can be removed when gnulib is updated with the fix:
  # https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commitdiff_plain;h=c44fe03b72687c9e913727724c29bdb49c1f86e3
  hardeningDisable = lib.optional stdenv.hostPlatform.isCygwin "fortify";
```

I'm not really a fan of this, because it won't break when the fix gets pulled in upstream, so we're likely to forget about it.
