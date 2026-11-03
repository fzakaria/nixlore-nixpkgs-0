From: "kryzar" <kryzar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: restic: fusermount not found in $PATH
Date: Tue, 03 Nov 2026 16:24:54 +0000
Message-ID: <582550.c6609466668@nixpkgs.nixlore.dev>
In-Reply-To: <582550@nixpkgs.nixlore.dev>
References: <582550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582550#issuecomment-6609466668
X-GitHub-Login: kryzar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2\. I had the same problem with go-mtpfs. It is caused by the removal of fuse2 in [#578828](https://github.com/NixOS/nixpkgs/pull/578828) . The program is now called fusermount3 and some applications expect the old fusermount name. I added a security wrapper with the old name in the fuse nixos module which fixed the go-mtpfs problem for me. [dchrist22@00e8923](https://github.com/dchrist22/nixpkgs/commit/00e892325b58596969c7cf340c69fcd0becbaee2)

So presumably this is not really a Nix problem and the solution should come from upstream for restic to accept `fusermount3` to?
