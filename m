From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse3: define alias on Darwin
Date: Thu, 12 Mar 2026 05:45:01 +0000
Message-ID: <497429.c4044141759@nixpkgs.nixlore.dev>
In-Reply-To: <497429@nixpkgs.nixlore.dev>
References: <497429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497429#issuecomment-4044141759
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed fixes for btfs, dislocker, and s3backer. It looks like gtk-frdp has been broken on Darwin for a while ([it hasn't been built on Hydra recently](https://hydra.nixos.org/job/nixpkgs/unstable/gtk-frdp.aarch64-darwin)), though adding `-DFUSE_DARWIN_ENABLE_EXTENSIONS=0` does silence the warnings for the fuse3 functions. [android-file-transfer](https://hydra.nixos.org/job/nixpkgs/unstable/android-file-transfer.aarch64-darwin) is in a similar state. [pyfuse3 only supports Linux](https://github.com/libfuse/pyfuse3/issues/121) so I updated `meta.platforms` to reflect this.
