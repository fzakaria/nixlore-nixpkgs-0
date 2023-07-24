From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 24 Jul 2023 16:04:03 +0000
Message-ID: <238557.c1648197624@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#issuecomment-1648197624
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why not just canonicalize the path with `realpath` before taking the directory? Then it shouldn't matter if we go through an additional indirection. I guess one can still come up with obscure cases where things break (eg. ppl messing with `$0` or copying `nixos-version` around without the profile), but that could be acceptable breakage in my opinion

You mean that we include the JSON file in the output of the nixos-version derivation but not have it be part of the system path?

Like have `/nix/store/xxxxxxx-nixos-version/share/nixos-version.json`, something like that.

In that case we could do something like `$(dirname $(dirname $(realpath $0)))/share/nixos-version.json` to get to the JSON file.

I would still like to have the JSON file in the top-level system closure though, and not depend on the `nixos-version` script necessarily. But I don't think we can reliably find this top-level dir from the `nixos-version` script, unless we assume that we're called from some link that allows us to `dirname` up to the profile dir.
