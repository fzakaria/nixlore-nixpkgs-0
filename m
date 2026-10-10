From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sshd: support match blocks in `settings`
Date: Sat, 10 Oct 2026 07:19:54 +0000
Message-ID: <572312.c6095058288@nixpkgs.nixlore.dev>
In-Reply-To: <572312@nixpkgs.nixlore.dev>
References: <572312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572312#issuecomment-6095058288
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You've probably already looked into it, but maybe one possible start is how home-manager did it (it's not for sshd but for ssh, but the match logic looks the same): https://github.com/nix-community/home-manager/blob/release-26.05/modules/programs/ssh.nix

I looked into writing a simpler version of this some time ago when I wanted to port my home-manager stuff to hjem. Turns out the indentation for blocks after "Match" etc. isn't required, everything in this file is just directives. But that also means that the order is important.

I guess you know most of this, but still
