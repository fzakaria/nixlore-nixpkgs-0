From: "dcunited001" <dcunited001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fcitx5
Date: Fri, 24 Oct 2025 12:08:54 +0000
Message-ID: <454887.c3442800079@nixpkgs.nixlore.dev>
In-Reply-To: <454887@nixpkgs.nixlore.dev>
References: <454887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454887#issuecomment-3442800079
X-GitHub-Login: dcunited001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did roll back to [nixos-unstable cb82756e](https://github.com/NixOS/nixpkgs/commit/cb82756ecc37fa623f8cf3e88854f9bf7f64af93), but I think that was after it was building. I'll check when I can

Fcitx5 needs to be be build as one environment. It's possible that there's some other Qt or Fcitx dependency in your system that's leaking through. 

You can try building a Nixos container system or writing a minimal system. Or 

- build with `nh os build -k -K $flakeUri` to save the failed build
- get the store path (check `nix log $drv` or however) 
- and `diff -r` the src directory with a clone of the project
