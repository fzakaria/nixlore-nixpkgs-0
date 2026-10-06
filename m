From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qrupdate: 1.2.0 -> 1.3.0
Date: Tue, 06 Oct 2026 15:13:27 +0000
Message-ID: <570627.c6019320268@nixpkgs.nixlore.dev>
In-Reply-To: <570627@nixpkgs.nixlore.dev>
References: <570627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570627#issuecomment-6019320268
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar , I took a look at those and have fixes for all of them.

- `general`: Octave versions deviated too far for compilation to work. (This has been happening with a lot of Octave packages recently, e.g., #569594.) Add `autoreconfHook` and re-generate the relevant files.
```
Summary:

  PASS                               20
  FAIL                                0

See the file /build/fntests.log for additional details.

15 (of 19) .m files have no tests.
```
- `strings`: Migrated to GitHub (why r-ryantm did not catch the next part) and updated to 1.3.2.
```
Summary:

  PASS                               21
  FAIL                                0

See the file /build/fntests.log for additional details.

0 (of 4) .m files have no tests.
```
- `communications`: Similar story as for `general`. But also the `pkg-config` package was missing, which meant a `PKG_CHECK_MODULE` macro was leaking from `configure.ac` to `configure`, causing a syntax error. 
```
Summary:

  PASS                              596
  FAIL                                0

See the file /build/fntests.log for additional details.

19 (of 122) .m files have no tests.
```
