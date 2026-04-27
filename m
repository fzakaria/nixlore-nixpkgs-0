From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/security: assertion 'security parameter in boot.kernelParams cannot be used when security.lsm is used' always fires
Date: Mon, 27 Apr 2026 14:39:20 +0000
Message-ID: <510901.c4327870490@nixpkgs.nixlore.dev>
In-Reply-To: <510901@nixpkgs.nixlore.dev>
References: <510901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510901#issuecomment-4327870490
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  `security.lsm = lib.mkForce [ ];` does seem to work! I assume that this is not the intended method though.

The issue lies in the fact that the original setting doesn't originate in `options` but is set via `config`, and as such has the same priority as the setting in your personal config; since the value is of type list, there's no conflict, but the lists are merged. It should probably be set to `mkDefault` or even `mkOptionDefault` in the security module I think. But overriding it with `mkForce` or any other `mkOverride` < 500 should do the trick. The values and aliases are defined here: https://github.com/NixOS/nixpkgs/blob/fbb0bdba8de2c4a87d8bf86e8c980c9c655faea3/lib/modules.nix#L1577-L1581
