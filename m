From: "tree-sapii" <tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-tpm-agent: keyutils (fixes #505869)
Date: Thu, 02 Apr 2026 21:02:12 +0000
Message-ID: <505874.c4180458157@nixpkgs.nixlore.dev>
In-Reply-To: <505874@nixpkgs.nixlore.dev>
References: <505874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505874#issuecomment-4180458157
X-GitHub-Login: tree-sapii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yet, /run/current-system/sw/bin/request-key doesn't exist on my system and I'm assuming on his too, so the kernel will try to call into userspace and fail and the program interprets that as keyutils don't exist.
>
> In that case, add `environment.systemPackages = with pkgs; [ keyutils ];` to your system configuration.

Then this is the solution. @vorburger, you can create a module for this package that starts up a service as well as adds the keyutils package to systemPackages.
