From: "TheNeikos" <TheNeikos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/vm: enable structuredAttrs for runInLinuxVM broke VMtesting
Date: Mon, 20 Apr 2026 13:56:56 +0000
Message-ID: <505925.c4281384670@nixpkgs.nixlore.dev>
In-Reply-To: <505925@nixpkgs.nixlore.dev>
References: <505925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505925#issuecomment-4281384670
X-GitHub-Login: TheNeikos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Any chance you had a look?

Looking at it myself, I think its mostly because adding `_structuredAttrs` at this point is kind of dangerous given that it's a generic entrypoint.

https://github.com/NixOS/nixpkgs/blob/105c3945ccb1d9db93fcb1d411662001f79f8009/pkgs/build-support/vm/default.nix#L407

This method could be called with _any_ derivation, and that derivation just might not support structuredAttrs yet.

So I do think that reverting this is IMO the correct path for now, and that derivations that _call_ `runInLinuxVM` can decide for themselves whether they support structuredAttrs or not.

---

As an example:

https://github.com/NixOS/nixpkgs/blob/105c3945ccb1d9db93fcb1d411662001f79f8009/pkgs/build-support/vm/default.nix#L733-L757

Here the `debs` attribute is clearly meant to be used an env variable in pre-structuredAttrs time. (In the same file, I'd like to add!)

As such, if one wishes to have this changed, a warning or so could be printed at first with a deprecation marker, but the change as it exists just breaks builds for no good reason IMO.
