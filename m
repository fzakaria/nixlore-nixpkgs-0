From: "Dvd-Znf" <Dvd-Znf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 14:57:08 +0000
Message-ID: <469975.c3646825665@nixpkgs.nixlore.dev>
In-Reply-To: <469975@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#issuecomment-3646825665
X-GitHub-Login: Dvd-Znf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

added the disabled test as you suggested,
but it still fails in "test/property/test_schema.py" with an interesting import file error
due to the test modules with the same name in different paths
```
==================================== ERRORS ====================================
____________ ERROR collecting chromadb/test/property/test_schema.py ____________
import file mismatch:
imported module 'test_schema' has this __file__ attribute:
  /build/source/chromadb/test/api/test_schema.py
which is not the same as the test file we want to collect:
  /build/source/chromadb/test/property/test_schema.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
```
```
=========================== short test summary info ============================
ERROR chromadb/test/property/test_schema.py
= 531 passed, 37 skipped, 2 xpassed, 3422 warnings, 1 error in 80.25s (0:01:20) =
```
i'll try adding "chromadb/test/property/test_schema.py" to the skipped paths and post the results
