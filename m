From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynitrokey: fix PIV applet
Date: Wed, 30 Sep 2026 11:57:24 +0000
Message-ID: <568555.rc4144305050@nixpkgs.nixlore.dev>
In-Reply-To: <568555.rc4143884449@nixpkgs.nixlore.dev>
References: <568555@nixpkgs.nixlore.dev> <568555.rc4143884449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568555#discussion_r4144305050
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynitrokey/default.nix b/pkgs/development/python-modules/pynitrokey/default.nix
> @@ -59,12 +60,6 @@ buildPythonPackage {
>      nethsm
>    ];
>  
> -  optional-dependencies = {

Weird. What I don't understand is:

- If `pyscard` is not in `dependencies`, the `optional-dependencies` doesn't do anything.
- If I add `pyscard` to `dependencies`, I can remove `optional-dependencies` and things still work.

What purpose does `optional-dependencies` serve here then?
