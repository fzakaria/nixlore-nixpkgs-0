From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scid-vs-pc: fix tarball hash
Date: Mon, 13 Jul 2026 18:26:23 +0000
Message-ID: <538736.c4961253705@nixpkgs.nixlore.dev>
In-Reply-To: <538736@nixpkgs.nixlore.dev>
References: <538736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538736#issuecomment-4961253705
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Just so that I understand their difference better, this is the info that I found on the topic:

> The main difference between fetchurl and fetchzip is in how they store the contents. fetchurl will store the unaltered contents of the URL within the Nix store. fetchzip on the other hand, will decompress the archive for you, making files and directories directly accessible in the future. fetchzip can only be used with archives. Despite the name, fetchzip is not limited to .zip files and can also be used with any tarball.

From this I infer that if the hash of the tarball changes because the actual _contents_ of the tarball has changed, then `fetchzip` can't really help with that, could it?
