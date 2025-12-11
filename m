From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.goblint-cil: init at 2.0.6
Date: Thu, 11 Dec 2025 14:58:31 +0000
Message-ID: <467888.c3642331659@nixpkgs.nixlore.dev>
In-Reply-To: <467888@nixpkgs.nixlore.dev>
References: <467888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467888#issuecomment-3642331659
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stepbrobd, I incorporated your suggestions.

I added `perl` as a `propagatedBuildInputs`. And now when running `cilly` I get:

```shell-session
Can't locate App/Cilly/CilConfig.pm in @INC (you may need to install the App::Cilly::CilConfig module) (@INC entries checked: /nix/store/8cdawa739l9x4prhs8xdvfbz4wp4x6mf-ocaml5.3.0-goblint-cil-2.0.6/bin/../lib/perl5 /nix/store/h2jsb5i4yfblr2f3ac2c7zpmlmj7zjym-perl-5.40.0/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi /nix/store/h2jsb5i4yfblr2f3ac2c7zpmlmj7zjym-perl-5.40.0/lib/perl5/site_perl/5.40.0 /nix/store/h2jsb5i4yfblr2f3ac2c7zpmlmj7zjym-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi /nix/store/h2jsb5i4yfblr2f3ac2c7zpmlmj7zjym-perl-5.40.0/lib/perl5/5.40.0) at ./result/bin/cilly line 46.
BEGIN failed--compilation aborted at ./result/bin/cilly line 46.
```

I tried to do some substitutions but I don't know perl and I'm getting a hard time understanding what is going on... I pushed a `tmp` commit with one of the thing I tried.

Regarding `cilly.native`, it fails with:

```shell-session
$ results/bin/cilly.native
Error: findlib: no such package goblint-cil.

Fatal error: exception GoblintCil__Errormsg.Error
```

Shouldn't the findlib stuff be handled correctly by `buildDunePackage`? Is there something else I am supposed to do?
