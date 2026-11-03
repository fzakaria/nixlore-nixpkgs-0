From: "dchrist22" <dchrist22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: fusermount not found in $PATH
Date: Tue, 03 Nov 2026 10:04:31 +0000
Message-ID: <582550.c6600704426@nixpkgs.nixlore.dev>
In-Reply-To: <582550@nixpkgs.nixlore.dev>
References: <582550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582550#issuecomment-6600704426
X-GitHub-Login: dchrist22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem with go-mtpfs. It is caused by the removal of fuse2 in https://github.com/NixOS/nixpkgs/pull/578828 . The program is now called fusermount3 and some applications expect the old fusermount name. I added a security wrapper with the old name in the fuse nixos module which fixed the go-mtpfs problem for me. https://github.com/dchrist22/nixpkgs/commit/00e892325b58596969c7cf340c69fcd0becbaee2
