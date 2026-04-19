From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security: assertion 'security parameter in boot.kernelParams cannot be used when security.lsm is used' always fires
Date: Sun, 19 Apr 2026 03:11:56 +0000
Message-ID: <510901.c4275066525@nixpkgs.nixlore.dev>
In-Reply-To: <510901@nixpkgs.nixlore.dev>
References: <510901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510901#issuecomment-4275066525
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> security.lsm = [ ];

Try `security.lsm = lib.mkForce [ ];`, does that work?

But yeah the problem is these lines:

https://github.com/NixOS/nixpkgs/blob/a4ee3fa6d21f15f790ec82867d5ab514c458f83f/nixos/modules/security/default.nix#L19-L23

Combined with your kernel conf.
