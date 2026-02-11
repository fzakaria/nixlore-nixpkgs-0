From: "what-the-functor" <what-the-functor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inetutils: build failure
Date: Wed, 11 Feb 2026 10:14:05 +0000
Message-ID: <488689.c3883479233@nixpkgs.nixlore.dev>
In-Reply-To: <488689@nixpkgs.nixlore.dev>
References: <488689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488689#issuecomment-3883479233
X-GitHub-Login: what-the-functor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not a C programmer but the error seems to come from this piece of code in `lib/openat-die.c` (L36-39):
> 
> #ifndef GNULIB_LIBPOSIX
>   error (exit_failure, errnum,
>          _("unable to record current working directory"));
> #endif
> Which was previously (2.6)
> 
> #ifndef GNULIB_LIBPOSIX
>   error (exit_failure, errnum, "%s",
>          _("unable to record current working directory"));
> #endif

That file comes from gnulib. There have been fixes lately, but that particular file hasn’t changed. https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=summary
