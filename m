From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: move to by-name
Date: Fri, 12 Jun 2026 15:25:48 +0000
Message-ID: <530512.c4692656158@nixpkgs.nixlore.dev>
In-Reply-To: <530512@nixpkgs.nixlore.dev>
References: <530512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530512#issuecomment-4692656158
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To do this, we have to also drop diffutils from the `inherit (prevStage)` overrides in `pkgs/stdenv/linux/default.nix`. Once the package lives in `pkgs/by-name`, that pin gives the top-level `diffutils` attribute a source location even though it is defined via `_internalCallByNamePackageFile`, which nixpkgs-vet rejects ([NPV-102](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-102)). Dropping the pin lets the by-name auto-definition stand on its own, at the cost of no longer reusing the bootstrap-stage build (hence staging).

What's the practical impact of not reusing the bootstrap-stage build? Does diffutils just get built an additional time? Or is there some other sort of impact that I'm not understanding here. Just want to get an idea of the result of this pr.
