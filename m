From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-functional-tests: test failure: local-overlay-store - nix-functional-tests:stale-file-handle
Date: Thu, 26 Mar 2026 10:06:29 +0000
Message-ID: <496466.c4133271622@nixpkgs.nixlore.dev>
In-Reply-To: <496466@nixpkgs.nixlore.dev>
References: <496466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496466#issuecomment-4133271622
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisects to https://github.com/torvalds/linux/commit/bd6ede8a06e89ca5a94a8b51cea792705d1b8ca2 which doesn't look wrong

The error that's "supposed" to occur comes from:

https://github.com/NixOS/nix/blob/8e6cda649a12964370addcdf68907b66661c3265/src/libutil/unix/file-system.cc#L215-L227

On v6.19-rc1, this returns `-ENOENT` in this test, which is ignored, which fails the test since an error was expected. With the overlayfs part of the linked kernel commit reverted, it returns `-ESTALE` as "expected". In a sense, both error codes are correct, since if a file exists in neither upperdir nor lowerdir it just does not exist. 

The test `stale-file-handle` is deliberately testing using the use case of using overlayfs "wrong", so it was probably not supposed to reliably fail anyway.

https://docs.kernel.org/filesystems/overlayfs.html

> If the underlying filesystem is changed, the behavior of the overlay is undefined, though it will not result in a crash or deadlock.
