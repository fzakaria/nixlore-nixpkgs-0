From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgformatter: 5.6 -> 5.9
Date: Mon, 05 Jan 2026 09:00:23 +0000
Message-ID: <474167.r3625989302@nixpkgs.nixlore.dev>
In-Reply-To: <474167@nixpkgs.nixlore.dev>
References: <474167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474167#pullrequestreview-3625989302
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks, and welcome to nixpkgs! ✨

This fixes a runtime error I'm currently seeing on `master`, presumably since the Perl 5.42 bump:

```
Uncaught exception: Uncaught exception: Uncaught exception: Uncaught exception: Possible precedence problem between ! and string eq at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/Beautify.pm line 510.
 at result/bin/pg_format line 20.
        main::__ANON__("Possible precedence problem between ! and string eq at /nix/s"...) called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/Beautify.pm line 510
        require pgFormatter/Beautify.pm called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        pgFormatter::CLI::BEGIN() called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        eval {...} called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        require pgFormatter/CLI.pm called at result/bin/pg_format line 46
Compilation failed in require at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26.
 at result/bin/pg_format line 20.
        main::__ANON__("Uncaught exception: Possible precedence problem between ! and"...) called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        pgFormatter::CLI::BEGIN() called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        eval {...} called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        require pgFormatter/CLI.pm called at result/bin/pg_format line 46
BEGIN failed--compilation aborted at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26.
 at result/bin/pg_format line 20.
        main::__ANON__("Uncaught exception: Uncaught exception: Possible precedence p"...) called at /nix/store/qi9a463479f6hbp88m460wqjl17nd4d8-perl5.42.0-pgformatter-5.6/bin/lib/pgFormatter/CLI.pm line 26
        require pgFormatter/CLI.pm called at result/bin/pg_format line 46
Compilation failed in require at result/bin/pg_format line 46.
 at result/bin/pg_format line 20.
        main::__ANON__("Uncaught exception: Uncaught exception: Uncaught exception: P"...) called at result/bin/pg_format line 46
```

Reviewed-by: thunze <thunze@users.noreply.github.com>
