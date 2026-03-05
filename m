From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xla: 0-unstable-2025-01-21 -> 0-unstable-2026-02-21
Date: Thu, 05 Mar 2026 16:42:26 +0000
Message-ID: <495323.c4006358010@nixpkgs.nixlore.dev>
In-Reply-To: <495323@nixpkgs.nixlore.dev>
References: <495323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495323#issuecomment-4006358010
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Aren't FODs disallowed to reference store paths? Well, in a way that's clearly visible to Nix that is. How did they sneak in?

That's a good question! I tracked this down to `buildBazelPackage` and in particular this line: https://github.com/NixOS/nixpkgs/blob/6f8f61df9e377f9dc9b0d18c45024ca6a57bb99a/pkgs/build-support/build-bazel-package/default.nix#L235

Because we are compressing the tar, the paths are garbled and sneak past the /nix/store path checker. I have a WIP branch that tars-but-does-not-compress the deps output and the checker correctly fires with this change. And AFAICT there is no upside to compressing here: the deps tarball is an intermediate/ephemeral build artifact, and we are just wasting cpu cycles compressing and decompressing it. 

This would also be a quality-of-life win for anyone working with `buildBazelPackage` IMHO. These /nix/store paths are a major source of deps hash volatility.

cc @Ericson2314 from our convo last night
