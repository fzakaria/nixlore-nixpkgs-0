From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.python.withPackages: respect package set overrides
Date: Tue, 06 Oct 2026 00:56:51 +0000
Message-ID: <556255.rc4190456591@nixpkgs.nixlore.dev>
In-Reply-To: <556255.patch.c98a3ab455ce@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev> <556255.patch.c98a3ab455ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255#discussion_r4190456591
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -211,10 +211,18 @@ let
>            in
>            assert myPython.pkgs.foobar == myPython.pkgs.numpy;

Do these two work?

```suggestion
          assert myPython.pkgs.foobar == myPython.pkgs.numpy;
          assert myPython.pkgs.python.pkgs.foobar == myPython.pkgs.numpy;
          assert myPython.pkgs.python.withPackages (ps: with ps; [ foobar ]) == myPython.withPackages (ps: with ps; [ numpy ]);
```
