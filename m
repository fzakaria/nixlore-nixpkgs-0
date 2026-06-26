From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 05:00:56 +0000
Message-ID: <534821.c4806504229@nixpkgs.nixlore.dev>
In-Reply-To: <534821@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#issuecomment-4806504229
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > remove programs.bezel and move its options under services.bezel
> 
> What if the user only wants the program to be installed with the udev rules configured and don't want to use systemd to start the daemon? Some might just run it using a shell script instead.

They can then do this (in my fork I added a udev package):

```nix
services.udev.packages = [ pkgs.bezel-udev-rule ];
```
