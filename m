From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libserial: init at 1.0.0-unstable-2025-09-02
Date: Sun, 29 Nov 2026 13:30:10 +0000
Message-ID: <570031.rc4731577927@nixpkgs.nixlore.dev>
In-Reply-To: <570031.rc4657556632@nixpkgs.nixlore.dev>
References: <570031@nixpkgs.nixlore.dev> <570031.rc4657556632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570031#discussion_r4731577927
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libserial/package.nix b/pkgs/by-name/li/libserial/package.nix

> Nothing wrong with them in general. I deliberately kept libserial out of buildInputs in this test so that the compiler and linker flags come from libserial.pc instead. That way the test also verifies the pkg-config file itself (libdir, includedir, install location), which is what you suggested testing in the other thread. With the upstream fix applied via fetchpatch ([crayzeewulf/libserial#204](https://github.com/crayzeewulf/libserial/pull/204)), the .pc paths are correct and the roundtrip test passes.

I just don't understand why do you want to test the `libserial.pc` artifact so strictly. All nixpkgs packages that rely upon `.pc` files of `buildInputs` don't worry about this so much. Also, IIRC you said at some point that this `libserial` package is a dependency of a package you want to add too to nixpkgs. Maybe you can just add _that_ package in this PR too, and we can review it and make sure that it finds `libserial` via the `.pc` file - that would make this `passthru.tests` test redundant IMO.

After all, `passthru.tests` of libraries should make it easy to verify the libraries work for their dependent packages - easier then simply building the dependent packages directly the way `nixpkgs-review` does. If you have a simple enough dependent package of `libserial` you want to add to nixpkgs, then just add it, and count on reviewers or yourself to run `nixpkgs-review` when `libserial` is modified.
