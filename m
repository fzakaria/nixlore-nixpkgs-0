From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ghdl-gcc
Date: Mon, 13 Apr 2026 02:00:30 +0000
Message-ID: <447662.c4233315501@nixpkgs.nixlore.dev>
In-Reply-To: <447662@nixpkgs.nixlore.dev>
References: <447662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447662#issuecomment-4233315501
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For interested parties, the actual problem is that in gcc 14+, there was a new system added for option configuration, which took the `lang.opt` files and generated these `lang.opt.urls` files with a python script, which were used in some way to specify the options. Basically, neither us or upstream were running the `gcc/regenerate-opt-urls.py` script to regenerate these files, which were required by the s-options target in the gcc makefile.
