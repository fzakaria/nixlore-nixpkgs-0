From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: test that all builtins are exported or explicitly excluded
Date: Mon, 13 Jul 2026 03:13:27 +0000
Message-ID: <541081.c4954095673@nixpkgs.nixlore.dev>
In-Reply-To: <541081@nixpkgs.nixlore.dev>
References: <541081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541081#issuecomment-4954095673
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My interpretation is : "some `builtins` should not be exported as `lib` because some other Nix implementation (such as lix) does not implement some `builtins` that the mainline Nix does", is that correct?

It’s not just Lix, but also older versions of Nix. `minfeatures.nix` declares our baseline.

> If that is, that's the other Nix implementation concern, not nixpkgs' And they should implement the missing `builtins` anyway, as it can be assumed that as soon as it's available in mainline Nix, it could be used anywhere

That’s not the case; we support multiple versions of multiple Nix implementations. That’s why we have the 2.18 baseline in `minfeatures.nix` and have a degree of CI testing for multiple Nix versions and Lix too.

> But in any case, if some `builtins` really need to be filtered out, and as mentioned in [#369215 (comment)](https://github.com/NixOS/nixpkgs/issues/369215#issuecomment-4951619664), we can use `removeAttrs`, which would make exporting libs a blocklist instead of an allowlist

A blocklist is precisely the problem: it means that new `builtins` that we shouldn’t be relying on will be exposed by default.
