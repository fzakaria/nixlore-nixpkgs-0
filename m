From: "NigelRook" <NigelRook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/samba: Fails to build when used with `package = pkgs.samba4Full`
Date: Thu, 12 Mar 2026 00:48:49 +0000
Message-ID: <498305.c4043154270@nixpkgs.nixlore.dev>
In-Reply-To: <498305@nixpkgs.nixlore.dev>
References: <498305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498305#issuecomment-4043154270
X-GitHub-Login: NigelRook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to actually be an issue with Ceph. I eventually tracked down the Samba4Full definition to https://github.com/NixOS/nixpkgs/blob/691c906e973f958932d67bf9bf93cf3172a0488c/pkgs/top-level/all-packages.nix#L8403-L8412

Using that definition minus the `enableCephFS = ...` line builds me a working samba.
