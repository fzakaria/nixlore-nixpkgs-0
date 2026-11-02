From: "mirdukkkkk" <mirdukkkkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: overlaying `texlive.pkgs.<bin package>` with a replacement that forces the original's outPath causes infinite recursion
Date: Mon, 02 Nov 2026 16:51:32 +0000
Message-ID: <582266.c6582908284@nixpkgs.nixlore.dev>
In-Reply-To: <582266@nixpkgs.nixlore.dev>
References: <582266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582266#issuecomment-6582908284
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I investigated this and found that the recursion is caused by `bin.nix` reading package versions from the final `texlive.pkgs` set.

I tested a small change that reads this metadata directly from `tlpdb` instead, avoiding the circular dependency.

The reproducer from this issue now evaluates successfully, and all affected binary derivations build successfully.

I'll open a PR with this change.
