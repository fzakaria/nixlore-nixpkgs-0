From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygments: patch CVE-2026-4539
Date: Wed, 25 Mar 2026 07:36:50 +0000
Message-ID: <503278.c4124404678@nixpkgs.nixlore.dev>
In-Reply-To: <503278@nixpkgs.nixlore.dev>
References: <503278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503278#issuecomment-4124404678
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with python env:
```console
./result/bin/python3 -c "
  import time
  from pygments.lexers import AdlLexer
  from pygments import lex
  malicious_input = 'A' * 10000 + '-'
  lexer = AdlLexer()
  start = time.time()
  list(lex(malicious_input, lexer))
  elapsed = time.time() - start
  print(f'Elapsed time: {elapsed:.2f}s')
  "
Elapsed time: 0.14s
```
