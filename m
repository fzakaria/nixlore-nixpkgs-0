From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3Packages.tornado
Date: Tue, 20 Jan 2026 15:19:09 +0000
Message-ID: <451233.c3773412710@nixpkgs.nixlore.dev>
In-Reply-To: <451233@nixpkgs.nixlore.dev>
References: <451233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/451233#issuecomment-3773412710
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not having this *exact* error, but still a timeout:

```
FAILED tornado/test/iostream_test.py::TestIOStreamSSL::test_future_write - TimeoutError: Operation timed out after 5 seconds
FAILED tornado/test/iostream_test.py::TestIOStreamSSLContext::test_future_write - TimeoutError: Operation timed out after 5 seconds
```

Builder in this case is very low-performance, so this isn't fixed by trying again. Can now be worked around by raising the timeout with an envvar though.
