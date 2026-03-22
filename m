From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Sun, 22 Mar 2026 13:35:58 +0000
Message-ID: <501176.c4106272340@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4106272340
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`taradino` has the shareware switch because it affects the produced executable. If I understood correctly then in case of `ironwail` the exact same binary can play both the regular and shareware version depending on the provided data. In that case I would avoid adding the override option to the package because it will force rebuild just to copy the data. I think a better solution is to create a `buildEnv` wrapper that symlinks both engine and data into a single output, similarly to [zeroad](https://github.com/NixOS/nixpkgs/blob/bbfd20b61d8e16cd361dd55cb8da9652f9987c18/pkgs/by-name/ze/zeroad/package.nix). The engine could be made overridable so that you could do something like `quake-shareware.override { engine = vkquake }`.
