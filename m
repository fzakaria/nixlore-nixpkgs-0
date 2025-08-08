From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Fri, 08 Aug 2025 19:59:53 +0000
Message-ID: <428076.c3169145234@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3169145234
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > So even with this new "ratchet" test, I still think we need to find a way to package and cache the minimum supported version, ideally outside of the `pkgs` tree.
> 
> Well, no, not really. The "minimum" you're referring to would be 2.18 after this PR. But 2.18 shouldn't be thought of a "minimum version" anymore, imho. "Exposing a version of _at least_ 2.18" is **one feature** that each supported implementation needs to "support". We can extend this to other feature checks later. But we can't "raise" this version, because Lix is just not going to report anything higher, ever.
> 
> This does _not_ mean, that Nix 2.18 is factually still supported after this PR. It would not be, because it's not available in Nixpkgs anymore.

I'm not convinced yet.

Currently this PR _is_ titled "drop 2.3 and raise minver to 2.18", however we also discussed the possibility of dropping 2.3 (from pkgs) _without_ raising the minver.

Either way, we need the minver to be packaged somewhere (even somewhere out-of-tree) to validate that that version actually evaluates nixpkgs. Regardless of whether it is 2.3 or 2.18.

IIUC, the reason the minver doesn't need to be supported/packaged-in this version of nixpkgs is because we want nixpkgs to be able to be evaluated by nix implementations installed on older systems. E.g. imagine someone with a NixOS 24.11 install wants to update to a new version, even install one or two packages from the latest unstable. Their `nix` is installed from 24.11, and may now be "unsupported", but they still need to be able to evaluate the latest nixpkgs revision (currently 25.11). I.e. minver doesn't relate to support of that nix version, but eval compatibility with it.
