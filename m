From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid-vs-pc: 4.26 -> 4.27
Date: Sun, 28 Jun 2026 15:17:00 +0000
Message-ID: <532969.c4826523907@nixpkgs.nixlore.dev>
In-Reply-To: <532969@nixpkgs.nixlore.dev>
References: <532969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532969#issuecomment-4826523907
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paraseba Does this PR actually build? Trying to build scid-vs-pc on `master`, Nix complains that there is a hash mismatch, which indeed seems to be the case:
```bash
$ nix-hash --type sha256 --to-sri $(nix-prefetch-url mirror://sourceforge/scidvspc/scid_vs_pc-4.27.tgz)
path is '/nix/store/zrjhixcmslnj60ham8bdv1vh2jhwamx8-scid_vs_pc-4.27.tgz'
sha256-aWN1w46dOW7VMACs8huvUsACtk3ggIS6BZ51BM9k+VM='
```

**EDIT:** Seems like the release was modified on Sourceforge side after the Nixpkgs bump happened. I created a PR to update the hash: https://github.com/NixOS/nixpkgs/pull/538736
