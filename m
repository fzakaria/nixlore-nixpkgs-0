From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-test-driver: use configuration file instead of scattered env vars
Date: Mon, 20 Apr 2026 21:14:59 +0000
Message-ID: <510385.rc3113718433@nixpkgs.nixlore.dev>
In-Reply-To: <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
References: <510385@nixpkgs.nixlore.dev> <510385.patch.f1bcb6173122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510385#discussion_r3113718433
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/src/test_driver/driver.py b/nixos/lib/test-driver/src/test_driver/driver.py
> @@ -309,7 +315,7 @@ def subtest(name: str) -> Iterator[None]:
>  
>          general_symbols = dict(
>              start_all=self.start_all,
> -            test_script=self.test_script,

This change broke running tests as `.driverInteractive` and calling `test_script()` in the REPL:
```
In [1]: test_script()
---------------------------------------------------------------------------
TypeError                                 Traceback (most recent call last)
Cell In[1], line 1
----> 1 test_script()

TypeError: 'PosixPath' object is not callable
```
Compared to
```
In [1]: test_script
Out[1]: <bound method Driver.test_script of <test_driver.driver.Driver object at 0x7f67d94306e0>>
```
previously
