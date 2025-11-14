From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux and bash-completion: Conflicting completion files
Date: Fri, 14 Nov 2025 21:59:12 +0000
Message-ID: <461700.c3534795247@nixpkgs.nixlore.dev>
In-Reply-To: <461700@nixpkgs.nixlore.dev>
References: <461700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461700#issuecomment-3534795247
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be reasonable to decrease `bash-completion` priority to allow packages bring their own completion. I can't reproduce the failure on `master` though. I tried a simple addition of both packages to `systemPackages`.

Is it how you do it? Do you have a minimal config to trigger it? By default `nixos/modules/programs/bash/bash-completion.nix` pulls in `bash-completion`.

As a workaround try installing package as `lib.hiPrio pkgs.tmux` instead of `tmux`.
