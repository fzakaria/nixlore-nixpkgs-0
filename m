From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ty: 0.0.38 -> 0.0.40; add ddogfoodd to maintainers
Date: Wed, 27 May 2026 19:23:12 +0000
Message-ID: <523288.c4557929906@nixpkgs.nixlore.dev>
In-Reply-To: <523288@nixpkgs.nixlore.dev>
References: <523288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523288#issuecomment-4557929906
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just repro'd this error with ty 0.0.40.

These type definitions are provided by `typeshed`, but there seems to have been a recent change to `select`'s 
https://github.com/python/typeshed/commit/bcb6399e155cb6444150fe98dfd9c24eb0343016 which were synced into `ty` as per their [changelog for `0.0.39`](https://github.com/astral-sh/ty/releases/tag/0.0.39) via https://github.com/astral-sh/ruff/pull/25172.

The result is that the members of the lists passed to `select` now requires a upper bound of `FileDescriptorLike`, which `socket` implements, but `None` certainly does not.
So passing `list[socket | None]` to `select` was valid so far, according to `typeshed` 😄 

This tells us that this is not a `ty` regression, and that the existing `assert` that is intended for type-narrowing purposes never influenced the type-checker anyway.

```diff
diff --git a/nixos/lib/test-driver/src/test_driver/machine/__init__.py b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
index 3dc4f1f8d171..2872ec88d2dd 100644
--- a/nixos/lib/test-driver/src/test_driver/machine/__init__.py
+++ b/nixos/lib/test-driver/src/test_driver/machine/__init__.py
@@ -1031,6 +1031,7 @@ class QemuMachine(BaseMachine):
             As soon as we read some data from the socket here, we assume that
             our root shell is operational.
             """
+            assert self.shell
             (ready, _, _) = select.select([self.shell], [], [], timeout_secs)
             return bool(ready)
 ```
 
 So simply adding this `assert` allows `nixos-test-driver` to build.
 
@GaetanLepage @ddogfoodd I suppose this means we'll have to submit the `assert` as a separate PR?
Alternatively, we can see if some type checking suppression pragma exists for this.
