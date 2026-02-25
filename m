From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix cairo linking on darwin
Date: Wed, 25 Feb 2026 06:11:24 +0000
Message-ID: <493787.c3957070426@nixpkgs.nixlore.dev>
In-Reply-To: <493787@nixpkgs.nixlore.dev>
References: <493787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493787#issuecomment-3957070426
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM! 

Before the fix:

```

[nix-shell:~/Documents/nixpkgs]$ Rscript -e "capabilities()[['cairo']]"
[1] FALSE

[nix-shell:~/Documents/nixpkgs]$ which R
/nix/store/4b84xgy5ifbgk3gigj1gqvd70zggi9jz-R-4.5.2-wrapper/bin/R
```

after the fix

```
brodrigues@Mac nixpkgs % nixpr-review 493787 rWrapper
Fetching PR #493787 from nixpkgs...

PR #493787: R: fix cairo linking on darwin
State: open
Commit: 3a41534cbdeb9f7ed78d4593aec18bab6f38d8ea
Packages: rWrapper

Entering nix shell with packages from PR #493787...

brodrigues@Mac nixpkgs % which R
/nix/store/v4d3dmy9kx70w63xkacvwv9p9rlfn2m4-R-4.5.2-wrapper/bin/R
brodrigues@Mac nixpkgs % Rscript -e "capabilities()[['cairo']]"
[1] TRUE
```
