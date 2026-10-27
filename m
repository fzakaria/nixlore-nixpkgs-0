From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper changes cause massive build time regressions
Date: Tue, 27 Oct 2026 21:43:53 +0000
Message-ID: <545973.c6454350757@nixpkgs.nixlore.dev>
In-Reply-To: <545973@nixpkgs.nixlore.dev>
References: <545973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545973#issuecomment-6454350757
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- #579802 

should fix this. Unlike #553221, which batches the `realpath` calls into one, it doesn’t run `realpath` at all: it resolves each `-L` path one component at a time in bash, running `readlink` only when it actually meets a symlink to follow. That also fixes existing correctness bugs that #553221 doesn’t (ancestor symlinks, `..` after a symlink, relative symlink targets). It also takes #553221’s idea of skipping `-L` directories that were already looked at. In my VM, where starting a process is slow, linking an empty program with 200 store `-L` directories each passed 8 times went from 9.1 s to 0.26 s. @pennae, if you could try it on the Lix `just setup` case, that would be a useful data point.
