From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tests.eval: init
Date: Fri, 08 May 2026 10:28:57 +0000
Message-ID: <477760.rc3208053536@nixpkgs.nixlore.dev>
In-Reply-To: <477760.patch.100054af18eb@nixpkgs.nixlore.dev>
References: <477760@nixpkgs.nixlore.dev> <477760.patch.100054af18eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477760#discussion_r3208053536
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/eval/python-overriding.nix b/pkgs/test/eval/python-overriding.nix
> @@ -0,0 +1,112 @@
> +{
> +  pkgs ? import <nixpkgs> { },
> +  lib ? import <nixpkgs/lib>,

nixpkgs-vet is unhappy:

> Nixpkgs is not allowed to use <nixpkgs> to refer to itself.

Maybe we can circumvent it by wrapping in python:
```python
"""
{ file, pkgs ? import <nixpkgs> { }, }:
pkgs.callPackages file { }
"""
```
