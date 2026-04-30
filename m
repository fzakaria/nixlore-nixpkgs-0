From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop `resholve` to unblock Python 2.7 removal
Date: Thu, 30 Apr 2026 21:22:14 +0000
Message-ID: <515180.c4356244824@nixpkgs.nixlore.dev>
In-Reply-To: <515180@nixpkgs.nixlore.dev>
References: <515180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515180#issuecomment-4356244824
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Sorry it was Claude's artifact. Surely, for packages with no install phase (script-only, no data files), we should use writeShellApplication over stdenv.mkDerivation + makeWrapper. It's less boilerplate and runs shellcheck at build time, which partially recovers the unresolvable-command validation resholve provided. Reserve makeWrapper for cases that need an actual install phase — data files, multi-file layouts, or substituteInPlace path rewrites (e.g. wgnord ships countries.txt/countries_iso31662.txt).~~

Edit: updated issue with better clarification
