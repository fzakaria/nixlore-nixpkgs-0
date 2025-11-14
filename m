From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux and bash-completion: Conflicting completion files
Date: Fri, 14 Nov 2025 22:52:39 +0000
Message-ID: <461700.c3534967500@nixpkgs.nixlore.dev>
In-Reply-To: <461700@nixpkgs.nixlore.dev>
References: <461700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461700#issuecomment-3534967500
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be mostly a Home Manager problem: https://github.com/nix-community/home-manager/issues/1668 https://github.com/nix-community/home-manager/issues/5168

Using `lib.hiPrio` on either of the packages does also fix the conflict.

Probably `tmux` should not install its own completions anymore now that they are included in `bash-completion`.  Currently the `tmux` package pulls from https://github.com/imomaliev/tmux-bash-completion, but that repo has been archived precisely because of the `bash-completion` update.  I can prepare a PR to do this.
