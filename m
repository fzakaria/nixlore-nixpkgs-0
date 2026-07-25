From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rsync: add ssh to $PATH
Date: Sat, 25 Jul 2026 20:02:37 +0000
Message-ID: <540051.c5080365515@nixpkgs.nixlore.dev>
In-Reply-To: <540051@nixpkgs.nixlore.dev>
References: <540051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540051#issuecomment-5080365515
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IDK if lib.getBin would be needed here
> 
> LGTM

This is a good catch actually. I would assume so, as `programs.openssh.pkgs` generally points to `pkgs.openssh`, which is not what you want in path, but rather `${pkgs.openssh}/bin/ssh` or the respective `lib` functionality.
