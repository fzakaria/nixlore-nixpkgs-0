From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: include c_ext module
Date: Sun, 07 Dec 2025 21:59:10 +0000
Message-ID: <461391.c3623541429@nixpkgs.nixlore.dev>
In-Reply-To: <461391@nixpkgs.nixlore.dev>
References: <461391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461391#issuecomment-3623541429
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I guess `leaveDotGit` is not a good idea after all.
> 
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/i46iialzwajmaqdxr0sa1fr6krq3ck22-source.drv':
>          specified: sha256-wM4EybnRcIO4iblhxC3lPZuhG4CCUi04hSN4PIZyCnY=
>             got:    sha256-QL8NxEcC2Z9pi+tCdm7hEBsj0C/ykMT5R1PgefUguxA=
> ```

Ehh... I can try to play with `postFetch` to carry over needed information (pre-compute) and then remove `.git` (saw [this comment mentioning `leaveDotGit`](https://github.com/NixOS/nixpkgs/issues/100498#issuecomment-1846499310)).  
Judging by [this comment for `.git` not being deterministic](https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-3080011802), there is a 2w old PR that will help to get rid of explicit `.git` removal.  
But this means that we still need custom injection of all that information.

P.S. Thank you for helping and for quick feedback.
