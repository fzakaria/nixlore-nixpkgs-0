From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vt: init at unstable-c6bd159
Date: Mon, 02 Nov 2026 17:03:51 +0000
Message-ID: <581291.c6583196355@nixpkgs.nixlore.dev>
In-Reply-To: <581291@nixpkgs.nixlore.dev>
References: <581291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581291#issuecomment-6583196355
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, cool. I was also concerned with not "unstable" usage of htslib. I also thought I'd use the last "release" of `vt` which still had a hard-coded copy of htslib. But that release was name "temporary release for homebrew" and it felt kinda wrong.

Hardcoded copy or pinned submodule is the same problem in the end
 Picking the latest commit was the right choice

 > I'm happy you invested the time here. Looks like we could simply provide a patch file that would apply the suggested changes to the Makefile. I'll give you access to my fork of nixpkgs and you should be able to push your current findings. I can continue if (still) necessary.

For this specific case,  instead a  patch file the combination of  `postPatch` + `substituteInPlace` is a better solution:
- we're not fixing anything in the Makefile, not even temporarily; these are just link flags for a nix build
- if a future release ever changes the Makefile, `--replace-fail` will match the exact string that moved, where a patch would need regenerating first. (Which is unlikely to happen, sadly).
