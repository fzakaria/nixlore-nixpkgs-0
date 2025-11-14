From: "galenhuntington" <galenhuntington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmux and bash-completion: Conflicting completion files
Date: Fri, 14 Nov 2025 22:09:31 +0000
Message-ID: <461700.c3534842416@nixpkgs.nixlore.dev>
In-Reply-To: <461700@nixpkgs.nixlore.dev>
References: <461700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461700#issuecomment-3534842416
X-GitHub-Login: galenhuntington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am using Home Manager with the `nixos-unstable` branch, and had `home.packages = [ … bash-completion … tmux … ]`, and get the error above.  (I am not on NixOS, but running Nix on top of Debian, so that may be a difference.)

For now my workaround is
```
bash-completion.overrideAttrs (old: { postInstall = "rm $out/share/bash-completion/completions/tmux"; })`
```
Not elegant but it prevents the conflict.
