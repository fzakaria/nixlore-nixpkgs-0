From: "collinfunk" <collinfunk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 9.11 -> 9.12
Date: Thu, 17 Sep 2026 02:33:11 +0000
Message-ID: <564032.c5707574167@nixpkgs.nixlore.dev>
In-Reply-To: <564032@nixpkgs.nixlore.dev>
References: <564032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564032#issuecomment-5707574167
X-GitHub-Login: collinfunk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdaniels5757 Hey, just a heads up. We made a quoting change to 'env' and 'printenv' which were a bit too aggressive. A large part of the rationale was improved robustness, avoiding applications getting confused with environment variables that may have newlines or other strange characters. Here is the old behavior:

```shell
$ env -i ENV='hello'$'\n''FAKE_ENV=goodbye' env
ENV=hello
FAKE_ENV=goodbye
```

Here is the new behavior, making it clear that `FAKE_ENV` is not an environment variable:

```shell
$ env -i ENV='hello'$'\n''FAKE_ENV=goodbye' ~/.local/bin/env
ENV='hello'$'\n''FAKE_ENV=goodbye'
```

However, this caused some issues that we did not foresee from our scanning of Debian Code Search [1] [2].

I suggest applying the patch @pixelb wrote, named `0001-env-printenv-only-quote-when-outputting-to-terminals.patch` [3]. That will make it only quote when standard output is a terminal, which should avoid the issues. The second patch, named `0002-env-printenv-support-quoting-style-to-control-quotin.patch` can be ignored. It adds a new long option, so it is best to defer to a future release.

Sorry for the extra work.

[1] https://lists.gnu.org/archive/html/coreutils/2026-09/msg00061.html
[2] https://lists.gnu.org/archive/html/coreutils/2026-09/msg00062.html
[3] https://lists.gnu.org/archive/html/coreutils/2026-09/msg00064.html
