From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protols: fix well-known types/imports support
Date: Thu, 04 Dec 2025 17:52:44 +0000
Message-ID: <465302.c3613558407@nixpkgs.nixlore.dev>
In-Reply-To: <465302@nixpkgs.nixlore.dev>
References: <465302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465302#issuecomment-3613558407
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current approach, the *.proto files from `protobuf` have the lowest priority of resolution in protols. Running in `nix-shell -p pkg-config protobuf_XXX` for example causes protols to jump to the well-known files from `protobuf_XXX` instead. Also passing import paths via `-i` or config file takes precedence over both.
