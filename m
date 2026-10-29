From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildBazelPackage: make work for bazel_8 and bazel_9
Date: Thu, 29 Oct 2026 21:04:26 +0000
Message-ID: <578925.c6508288948@nixpkgs.nixlore.dev>
In-Reply-To: <578925@nixpkgs.nixlore.dev>
References: <578925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578925#issuecomment-6508288948
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a closer look
- as-is `bazel_9/build-support` lacks some features or conveniences: no test phase, no automatic passing of c/cxx/linker flags, didn't dig further
- `buildBazelPackage` here doesn't use `bazel vendor` command but rather creates `vendor_dir` from `$bazelOut/external` manually, not sure how correct it is

Overall looks like a good start - removes enableNixHacks for 8+, close enough to existing 7, works for linked packages, didn't spot anything bad as long as builds succeed :+1:
