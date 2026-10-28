From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia_113{, -bin}: 1.13.2 -> 1.13.3
Date: Wed, 28 Oct 2026 03:24:37 +0000
Message-ID: <579566.c6459848406@nixpkgs.nixlore.dev>
In-Reply-To: <579566@nixpkgs.nixlore.dev>
References: <579566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579566#issuecomment-6459848406
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failure on aarch64-darwin, already failing on hydra, but seems to be for different reasons:

For the source build, failure when building the bundled blas:

```
 ******* FATAL ERROR - COMPUTED RESULT IS LESS THAN HALF ACCURATE *******
           EXPECTED RESULT   COMPUTED RESULT
       1       0.00000          0.266733
 ******* cblas_sgemm  FAILED ON CALL NUMBER:
   4540: cblas_sgemm ( CblasRowMajor,  CblasNoTrans,  CblasNoTrans,
                      1,  1,  0, 1.0, A,  2, B,  1, 0.0, C,  2).

 ******* FATAL ERROR - TESTS ABANDONED *******
```

For the bin package, a single test failure:

```
Test Summary:                                                  |     Pass  Fail  Broken     Total      Time
  Overall                                                      | 70177159     1     446  70177606  21m46.0s
......
    threads                                                    |      144     1               145   3m07.6s
```
