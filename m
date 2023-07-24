From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: rebuild less derivations on nixpkgs/config hash changes.
Date: Mon, 24 Jul 2023 15:10:12 +0000
Message-ID: <238557.c1648097610@nixpkgs.nixlore.dev>
In-Reply-To: <238557@nixpkgs.nixlore.dev>
References: <238557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238557#issuecomment-1648097610
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

why not just canonicalize the path with `realpath` before taking the directory? Then it shouldn't matter if we go through an additional indirection. I guess one can still come up with obscure cases where things break (eg. ppl messing with `$0` or copying `nixos-version` around without the profile), but that could be acceptable breakage in my opinion
