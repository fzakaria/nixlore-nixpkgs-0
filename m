From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Mon, 22 Sep 2025 13:21:43 +0000
Message-ID: <443122.c3319000773@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3319000773
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is awkward that names are determined prior to build, and so cannot be affected by Bash hooks, but compositionality is a high price to pay here

I'm in no way opposed to a hook for most of what occurs here, but this argument makes no sense to me. You're not paying a compositionality price here. `buildKernelModule` is as composable as `stdenv.mkDerivation` or `stdenvNoCC.mkDerivation`, due to using `lib.extendMkDerivation`. You're right to point out that those build helpers aren't easy to compose, but you're paying nothing extra beyond their essential nature.

All that's happened is changing the defaults in a way that makes sense for building a kernel module. That's it. 

Am I missing something? It seems a tempest in a tea kettle to focus on composition when most of what's going on is shifting of defaults so that we have uniformity with how kernel module derivations are expressed in Nixpkgs.
