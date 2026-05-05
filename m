From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.celery
Date: Tue, 05 May 2026 07:13:10 +0000
Message-ID: <516582.c4377209906@nixpkgs.nixlore.dev>
In-Reply-To: <516582@nixpkgs.nixlore.dev>
References: <516582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516582#issuecomment-4377209906
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On each build I am seeing different tests fail. In one run it's:
```
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_mark_as_done - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_mark_as_started - AssertionError: assert 'PENDING' == 'STARTED'
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_mark_as_revoked - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_cleanup - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
```
while on the next it is:
```
FAILED t/unit/backends/test_database.py::test_DatabaseBackend::test_mark_as_done - sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) no such table: ...
```

In two different runs, git bisect identified two different commits. Unless I'm holding it wrong, this appears to be an issue of reproducability.
