From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap GHC from source
Date: Sun, 05 Apr 2026 23:25:46 +0000
Message-ID: <503150.c4189714921@nixpkgs.nixlore.dev>
In-Reply-To: <503150@nixpkgs.nixlore.dev>
References: <503150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503150#issuecomment-4189714921
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It actually looks like ghc 0.29 can be bootstrapped from CC!

> Booting/porting from C (.hc) files
>
> This section is for people trying to get GHC going by using the supplied intermediate C (.hc) files. This would probably be because no binaries have been provided, or because the machine is not "fully supported."
>
> To boot from C (.hc) files, you need the regular source distribution (ghc-0.26-src.tar.gz) and also some extra files in ghc-0.26-hc-files.tar.gz. DON'T FORGET any extra .hc files for profiling, concurrent, parallel, ...
>
> Whatever you want to build, just unpack all the files "together":
>
> % cd <wherever>
> % gunzip -c ghc-0.26-src.tar.gz      | tar xf -
> % gunzip -c ghc-0.26-hc-files.tar.gz | tar xf -      # basic...
> % gunzip -c ghc-0.26-prof-hc-files.tar.gz | tar xf - # profiling...
> % gunzip -c ghc-0.26-conc-hc-files.tar.gz | tar xf - # concurrent...
> .. etc ...
>
> For the "it's been tried before" machines, the normal configure/build procedure will probably work; just keep your eyes peeled for mischief.
>
> WORD OF WISDOM: Be sure you have a suitable GCC (GNU C compiler); please see section [port-info](file:///home/gavin/Downloads/ghc-0.29/ghc/docs/install_guide/installing.html#port-info) for any specific requirements for your machine.
>
> You'll need plenty of disk space to do this whole procedure!
>
> Do configure; sh < STARTUP; cd ghc; make all; test it!
>
> Go ahead and try configure, as described Section Configuring (GHC specifics in Section Configuring-GHC).
>
> The key configure option is --with-hc=c. A typical going-via-C invocation might be:
>
> % ./configure  --prefix=/local/fp --with-hc=c   # basic + profiling
>
> Other common possibilities might be:
>
> % ./configure --with-hc=c --disable-profiling   # basic only
>
> % ./configure --with-hc=c --enable-concurrent --enable-parallel
        # basic + profiling + concurrent + parallel
>
> Next, run STARTUP in the usual way, as described in Section STARTUP.
>
> It's now time to type cd ghc; make all! This "should" work, especially, on a known machine. Also, it can take a VERY long time (esp. on oldish machines), so it's good to run overnight, on a quiet machine, nice'd, etc., etc.
>
> When it's all built, test your alleged GHC system, as suggested in section GHC_test.

It looks like the configure file has to be patched though
