From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failures: many packages' src attribute have changed resulting in a mismatched hash
Date: Wed, 17 Dec 2025 19:44:44 +0000
Message-ID: <471498.c3666884759@nixpkgs.nixlore.dev>
In-Reply-To: <471498@nixpkgs.nixlore.dev>
References: <471498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471498#issuecomment-3666884759
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can hit it with the ol' `diffoscope`, I used it on `above` with:

1. `nix build nixpkgs#above.src`
2. `nix build nixpkgs#above.src --rebuild --keep-failed`
3. It will tell you where the failed build is
4. mkdir out
5. `tar -xf /nix/var/nix/blah/blah/download.tar.gz -C out`
6. `diffoscope result/ out/Above-2.8/`

so for the case of Above, it looks like the tag was mutated.
