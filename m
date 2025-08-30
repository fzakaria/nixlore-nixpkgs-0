From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: fix meta shadowing
Date: Sat, 30 Aug 2025 19:55:34 +0000
Message-ID: <438707.c3239509919@nixpkgs.nixlore.dev>
In-Reply-To: <438707@nixpkgs.nixlore.dev>
References: <438707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438707#issuecomment-3239509919
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only remaining cases now (excluding non-overrides like `buildVimPlugin`) are:

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L355-L357

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L1798-L1812

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L1818-L1820

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L2881-L2885

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L3477-L3481

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L3490-L3512

https://github.com/NixOS/nixpkgs/blob/ccfc7eb580c45c65d0705f3efc9acf701ec469a9/pkgs/applications/editors/vim/plugins/overrides.nix#L4007-L4021

Are these all cases where the base package has no `meta` or explicitly needs to be ignored?

For cases where there is no `meta`, but we would want if if it was added, should we use `meta = old.meta or { } //`?
