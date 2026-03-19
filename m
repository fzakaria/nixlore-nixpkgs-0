From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.makeScope: allow overriding callPackage
Date: Thu, 19 Mar 2026 21:35:38 +0000
Message-ID: <500752.c4093446845@nixpkgs.nixlore.dev>
In-Reply-To: <500752@nixpkgs.nixlore.dev>
References: <500752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500752#issuecomment-4093446845
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do we need release notes for this?
because

```nix
lib.makeScope lib.callPackageWith (self: {
  inherit (self) callPackage;
})
```

now throws an infinite recursion error

i mean inheriting from self in a fixed point attrset is generally stupid but there was one case in nixpkgs (octave packages) so it might break stuff for people.

Also thanks for adding the tests.
