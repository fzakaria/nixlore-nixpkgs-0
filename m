From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix broken nix syntax
Date: Sat, 23 May 2026 16:58:02 +0000
Message-ID: <523048.c4526006109@nixpkgs.nixlore.dev>
In-Reply-To: <523048@nixpkgs.nixlore.dev>
References: <523048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523048#issuecomment-4526006109
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just rebuilt `ceph.src` on f83fc3c307e74bc5fd5adb7eb6b8b13ffd2a36e1 without issue.
The [*finalAttrs* pattern is standard fare for *stdenv*](https://github.com/NixOS/nixpkgs/blob/fde71be6c05473df0440086ad6e60844800152ea/doc/stdenv/stdenv.chapter.md#using-stdenv-sec-using-stdenv) and the documentation even states that this is preferred.
Using it with [*applyPatches* which uses *extendMkDerivation*](https://github.com/NixOS/nixpkgs/blob/fde71be6c05473df0440086ad6e60844800152ea/pkgs/build-support/trivial-builders/default.nix#L1001) should work just fine.

Do you have any specific eval or build logs in which this fails to evaluate so we can investigate further?
Which specific commit of *nixpkgs* are you using, which version of Nix, etc.?
