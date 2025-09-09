From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-prefetch-darcs: init
Date: Tue, 09 Sep 2025 04:28:15 +0000
Message-ID: <439865.c3268826401@nixpkgs.nixlore.dev>
In-Reply-To: <439865@nixpkgs.nixlore.dev>
References: <439865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439865#issuecomment-3268826401
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Made an important tweak: always output the the latest context as a file to the store so that it can be used as needed (such as in `darcs clone --context=$CONTEXT_FILE_FROM_NIX_STORE`). It will be removed at garbage collection, but exported as a string in the JSON it could easily fill the $PAGER—especially without cloning without a darcs-hash/context/tag (which is probably why `--context` takes a file).

I have updated the shell session outputs in the main post.
