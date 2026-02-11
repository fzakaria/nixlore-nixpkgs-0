From: "dwinkler1" <dwinkler1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 05:04:07 +0000
Message-ID: <488689.c3882150947@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3882150947
X-GitHub-Login: dwinkler1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not a C programmer but the error seems to come from this piece of code in `lib/openat-die.c` (L36-39):

```C
#ifndef GNULIB_LIBPOSIX
  error (exit_failure, errnum,
         _("unable to record current working directory"));
#endif
```

Which was previously (2.6)

```C
#ifndef GNULIB_LIBPOSIX
  error (exit_failure, errnum, "%s",
         _("unable to record current working directory"));
#endif
```
