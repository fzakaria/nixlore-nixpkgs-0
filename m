From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Module system types.attrTag implement declaration info in options
Date: Sat, 13 Jun 2026 20:01:14 +0000
Message-ID: <531031.rc3408533046@nixpkgs.nixlore.dev>
In-Reply-To: <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
References: <531031@nixpkgs.nixlore.dev> <531031.patch.495906d50abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531031#discussion_r3408533046
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix

Orthogonal to this PR, but somewhat related:

The existing `getSubOptions` impl looks like it wouldn't propagate sub-options from tags-options of a submodule-type.

We could do something like:
```nix
getSubOptions = prefix: mapAttrs (
  tagName: tagOption:
  let
    opt = tagOption // { loc = prefix ++ [ tagName ]; }
  in
  {
    inherit opt;
    subopts = opt.type.getSubOptions opt.loc;
  }
) tags;
```

...which `lib.optionAttrSetToDocList` will flatten when collecting sub-options.
