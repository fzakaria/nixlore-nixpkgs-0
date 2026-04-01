From: "one-d-wide" <one-d-wide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: fix pandoc server
Date: Wed, 01 Apr 2026 08:38:51 +0000
Message-ID: <505036.c4168476425@nixpkgs.nixlore.dev>
In-Reply-To: <505036@nixpkgs.nixlore.dev>
References: <505036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505036#issuecomment-4168476425
X-GitHub-Login: one-d-wide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I compiled pandoc from upstream source with -f-embed_data_files, and it has the same issue.

```sh
$ cabal install pandoc-cli -f-embed_data_files

$ echo "``test``" | ~/.cabal/bin/pandoc -f rst -t markdown -o - -
`test`

$ ~/.cabal/bin/pandoc server &
Starting server on port 3030...
$ curl -X POST --json '{"text": "``test``", "from": "rst", "to": "markdown"}' -o - http://127.0.0.1:3030
{"error":"Could not find data file data/data/abbreviations"}

$ strings ~/.cabal/bin/pandoc | grep -C5 -- "saec\." || echo "No plaintext abbreviations"
No plaintext abbreviations
```

In case it's something weird with NixOS, I checked Gentoo package - same results.
