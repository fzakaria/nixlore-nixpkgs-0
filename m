From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regclient: fix build
Date: Sat, 03 Oct 2026 14:50:56 +0000
Message-ID: <569689.c5970277301@nixpkgs.nixlore.dev>
In-Reply-To: <569689@nixpkgs.nixlore.dev>
References: <569689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569689#issuecomment-5970277301
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I assume you are talking about this error in the `fixupPhase`:
> 
> ```
> stripping (with command strip and flags -S -p) in /nix/store/89mj6nhqcbxb0wr3r3238kmc1yg32dhw-regclient-0.11.6-regsync/bin
> /nix/store/yzh0fbrlmkv6m2y6km6zn6mwnwdv51xf-multiple-outputs.sh: line 214: : invalid variable name
> ```

Yes, the error is from `_multioutPropagateDev`, which expects `outputBin` to be set.
