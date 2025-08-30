From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix meta shadowing
Date: Sat, 30 Aug 2025 19:39:05 +0000
Message-ID: <438707.c3239502090@nixpkgs.nixlore.dev>
In-Reply-To: <438707@nixpkgs.nixlore.dev>
References: <438707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438707#issuecomment-3239502090
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for identifying and fixing the issue quickly!

I see a few overrides that still shadow `meta` without including `old.meta`. Are these all cases where the overridden package doesn't have a `meta` or we deliberately want to replace it?

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L280-L291

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L338-L344

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L355-L357

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1015-L1025

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1051-L1060

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1187-L1193

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1798-L1812

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1818-L1820

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1946-L1950

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L1975-L1985

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L2881-L2885

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3390-L3399

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3477-L3481

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3490-L3512

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3679-L3695

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3759-L3766

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3768-L3782

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L3793-L3799

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L4007-L4021

https://github.com/NixOS/nixpkgs/blob/1371528ffe02e0a2ca4daeb949d60daae183e0c5/pkgs/applications/editors/vim/plugins/overrides.nix#L4231-L4252
