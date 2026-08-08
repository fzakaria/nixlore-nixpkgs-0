From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frostwire-bin: migrate to by-name, modernize, use replace-fail, add patchShebangs
Date: Sat, 08 Aug 2026 15:02:45 +0000
Message-ID: <530762.c5226668825@nixpkgs.nixlore.dev>
In-Reply-To: <530762@nixpkgs.nixlore.dev>
References: <530762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530762#issuecomment-5226668825
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for catching that! The upstream wrapper script had a hardcoded #!/bin/bash shebang, which failed on pure NixOS. I've added patchShebangs to the derivation to resolve this.

To make sure this doesn't happen again, I also updated my nixpkgs-review-gha workflow to automatically execute the built binaries after the review step completes, so I can catch runtime breakages in CI.
