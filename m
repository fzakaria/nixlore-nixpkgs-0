From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Build Failures with CMake 4
Date: Mon, 13 Oct 2025 03:58:25 +0000
Message-ID: <445447.c3395775986@nixpkgs.nixlore.dev>
In-Reply-To: <445447@nixpkgs.nixlore.dev>
References: <445447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3395775986
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest adding a template to the instructions at the top, for when we have to open a PR on an upstream project where this issue hasn’t been tackled yet. Something like this:

```
CMake 4, released half a year ago, [has dropped compatibility with versions older than 3.5](https://cmake.org/cmake/help/v4.0/release/4.0.html#deprecated-and-removed-features).

This patch bumps the minimal required version of CMake to 3.10.

I've set it to 3.10, so it doesn’t get deprecated as soon as 3.5 will be, and yet doesn’t impose a too new CMake release to build.
For reference, [the oldest maintained LTS debian already has 3.18](https://packages.debian.org/bullseye/cmake).

This issue has come up recently on [nixpkgs](https://nixos.org), where a migration to CMake 4 is underway. See NixOS/nixpkgs/issues/445447 for reference.
```
EDIT: added context recommended by @nim65s. Thanks!
