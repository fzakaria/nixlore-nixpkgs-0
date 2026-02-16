From: "nelhage" <nelhage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell: No modes
Date: Mon, 16 Feb 2026 20:37:02 +0000
Message-ID: <476684.c3910420974@nixpkgs.nixlore.dev>
In-Reply-To: <476684@nixpkgs.nixlore.dev>
References: <476684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476684#issuecomment-3910420974
X-GitHub-Login: nelhage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm the change in #411500 broke it. If I manually apply `ASPELL_CONF`, we can ablate and see the difference:

```console
$ cat /nix/store/shs880q512vcygchw7g740fci76y98fc-aspell-env/bin/aspell
#! /nix/store/vlfjhc9730i65q1xhzf51kzh58s9kxnp-bash-5.3p9/bin/bash -e
export ASPELL_CONF='dict-dir /nix/store/shs880q512vcygchw7g740fci76y98fc-aspell-env/lib/aspell; data-dir /nix/store/shs880q512vcygchw7g740fci76y98fc-aspell-env/share/aspell'
exec "/nix/store/fwcadhs77049rjq6skq9prg51dgaj6pr-aspell-0.60.8.1/bin/aspell"  "$@"

# Use the full `ASPELL_CONF`
$ ASPELL_CONF='dict-dir /nix/store/shs880q512vcygchw7g740fci76y98fc-aspell-env/lib/aspell; data-dir /nix/store/shs880q512vcygchw7g740fci76y98fc-aspell-env/share/aspell' /nix/store/fwcadhs77049rjq6skq9prg51dgaj6pr-aspell-0.60.8.1/bin/aspell --help 2>&1 | grep -A10 'Available Filters'
Available Filters (and associated options):
    Filters can be added or removed via the "filter" option.

  url filter: filter to skip URL like constructs


Available Filter Modes:

# Only pass `dict-dir`
$ ASPELL_CONF='dict-dir /nix/store/shs880q512vcygchw7g740fci76y98fc-aspell-env/lib/aspell' /nix/store/fwcadhs77049rjq6skq9prg51dgaj6pr-aspell-0.60.8.1/bin/aspell --help 2>&1 | grep -A10 'Available Filters'
Available Filters (and associated options):
    Filters can be added or removed via the "filter" option.

  url filter: filter to skip URL like constructs

  nroff filter: filter for dealing with Nroff documents

  markdown filter: filter for Markdown/CommonMark documents
  --[dont-]markdown-skip-ref-labels
                              skip link labels in link reference definitions
  --[dont-]markdown-multiline-tags
```

Note the last invocation -- with no `data-dir` -- has the filters configured.
