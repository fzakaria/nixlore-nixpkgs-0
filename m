From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] minimal-bootstrap: Add supporting packages for gcc-ng refactor
Date: Sat, 01 Aug 2026 17:29:06 +0000
Message-ID: <532616.c5152556043@nixpkgs.nixlore.dev>
In-Reply-To: <532616@nixpkgs.nixlore.dev>
References: <532616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532616#issuecomment-5152556043
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Considering since these aren't supposed to be in stdenv, i think it might be reasonable to add them as disallowed but if the git diff would be messy, may be a change for the future instead.

Yes, my wording was unclear there. These should already be automatically blocked by [disallowedInStdenv](https://github.com/NixOS/nixpkgs/blob/481fbc1f6c7a089244732d605957b61b8415680b/pkgs/stdenv/linux/stage0.nix#L114):
```nix
disallowedInFinalStdenv = lib.attrsets.catAttrs "out" (
  builtins.filter (drv: lib.attrsets.isDerivation drv) (builtins.attrValues minimal-bootstrap)
);
```
I think it would have been possible to target `master` on this PR with a hack here to filter out the new so-far-unused packages (to "permit" these in stdenv), with a clean-up on staging. I believe `disallowedPrerequisites` is the only thing causing the stdenv rebuild here, but I might be wrong.
