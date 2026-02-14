From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] various: refactor and move to pkgs/by-name
Date: Sat, 14 Feb 2026 01:06:26 +0000
Message-ID: <486114.rc2806725820@nixpkgs.nixlore.dev>
In-Reply-To: <486114.patch.9230e29dbc1a@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev> <486114.patch.9230e29dbc1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114#discussion_r2806725820
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/sks/package.nix b/pkgs/by-name/sk/sks/package.nix

This breaks `pkgsStatic.sks`.

Looks like this is a common problem for ocaml packages, it was also found in https://github.com/NixOS/nixpkgs/pull/485689#discussion_r2752745547.

Applying the exact same change (adding `depsBuildBuild = [ buildPackages.stdenv.cc ];`) doesn't fix it.
