From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml: Enable tests for the ocaml compilers
Date: Thu, 15 Jan 2026 01:01:21 +0000
Message-ID: <479795.c3752388534@nixpkgs.nixlore.dev>
In-Reply-To: <479795@nixpkgs.nixlore.dev>
References: <479795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479795#issuecomment-3752388534
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built all the supported ocamls, and it seems the fairly old 4.9 (March 2020) and 4.10 (December 2020) compilers cannot even run the tests as they get the following error:

```
ocaml> File "testing.ml", line 1:
ocaml> Error: Could not find the .cmi file for interface testing.mli.
ocaml> File "lexcmm.mli", line 16, characters 28-42:
ocaml> 16 | val token: Lexing.lexbuf -> Parsecmm.token
ocaml>                                  ^^^^^^^^^^^^^^
ocaml> Error: Unbound module Parsecmmmake[3]: *** [Makefile:46: testing.cmx] Error 2
```

Update the PR to disable checks on these two older versions.
