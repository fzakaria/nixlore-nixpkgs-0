From: "peterwaller-arm" <peterwaller-arm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git: 23.0.0-unstable-2026-04-05 -> 23.0.0-unstable-2026-04-19
Date: Tue, 21 Apr 2026 12:34:55 +0000
Message-ID: <509468.r4147660897@nixpkgs.nixlore.dev>
In-Reply-To: <509468@nixpkgs.nixlore.dev>
References: <509468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509468#pullrequestreview-4147660897
X-GitHub-Login: peterwaller-arm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I found the likely root cause; my llvmPackages_git was being built with a clang stdenv; nixpkgs builds with a gcc stdenv.

Recently PCH was enabled for unit tests but polly overrides the RTTI flags, so I sent a PR here to align them. https://github.com/llvm/llvm-project/pull/193209

Reviewed-by: peterwaller-arm <peterwaller-arm@users.noreply.github.com>
