From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/apparmor: fix lsm loading order
Date: Sun, 21 Jun 2026 06:58:00 +0000
Message-ID: <533428.c4761188321@nixpkgs.nixlore.dev>
In-Reply-To: <533428@nixpkgs.nixlore.dev>
References: <533428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533428#issuecomment-4761188321
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Given that this may really be a BPF issue to begin with, an alternative approach could be to load BPF last instead, something like:
>
> [...]
>
> This would also leave room for other security modules that might run into similar issues, such as SELinux down the line, to be loaded before BPF as well.

cc  @RossComputerGuy is this a problem with SEL too?

I can confirm the `(lib.mkAfter ["bpf"]) ` fix, and to me that sounds like it'd be more appropriate. But will wait for Ross to take a look.
