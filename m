From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools-rust: fix python version inconsistency
Date: Tue, 23 Dec 2025 03:26:00 +0000
Message-ID: <473299.c3684942824@nixpkgs.nixlore.dev>
In-Reply-To: <473299@nixpkgs.nixlore.dev>
References: <473299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473299#issuecomment-3684942824
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3.13-word-count` is failing for unrelated reason
```
error: trailing semicolon in macro used in expression position
   --> build.rs:23:87
    |
 23 |     ($fmt: literal $(, $args: expr)+) => { return Err(format!($fmt $(,$args)+).into()); };
    |                                                                                       ^
...
125 |             bail!("{} value of {:?} does not exist", var, path)
    |             --------------------------------------------------- in this macro invocation
    |
    = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in a future release!
    = note: for more information, see issue #79813 <https://github.com/rust-lang/rust/issues/79813>
    = note: macro invocations at the end of a block are treated as expressions
    = note: to ignore the value produced by the macro, add a semicolon after the invocation of `bail`
    = note: this error originates in the macro `bail` (in Nightly builds, run with -Z macro-backtrace for more info)
error: trailing semicolon in macro used in expression position
   --> build.rs:23:87
    |
 23 |       ($fmt: literal $(, $args: expr)+) => { return Err(format!($fmt $(,$args)+).into()); };
    |                                                                                         ^
...
383 | /         bail!(
384 | |             "Detected multiple possible python versions, please set the PYO3_PYTHON_VERSION \
385 | |             variable to the wanted version on your system\nsysconfigdata paths = {:?}",
386 | |             sysconfig_paths
387 | |         )
    | |_________- in this macro invocation
    |
```
