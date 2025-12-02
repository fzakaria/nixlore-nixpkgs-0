From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3.pkgs.beets: allow to override passthru
Date: Tue, 02 Dec 2025 14:58:51 +0000
Message-ID: <467091.rc2581569403@nixpkgs.nixlore.dev>
In-Reply-To: <467091.patch.23b24be9a4f9@nixpkgs.nixlore.dev>
References: <467091@nixpkgs.nixlore.dev> <467091.patch.23b24be9a4f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467091#discussion_r2581569403
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beets/default.nix b/pkgs/development/python-modules/beets/default.nix

I'd introduce a `let` with all the attributes instead of the recursive one here (since `buildPythonPackage` doesn't support `finalAttrs` like in `stdenv.mkDerivation`).

The reason for doing so is that it's harder to forget about prefixing `beets.` because it will just result in an evaluation error.
