From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enhancement: Reduce the amount of attrs inherited in derivation builders to improve file positioning
Date: Thu, 11 Jun 2026 21:39:59 +0000
Message-ID: <488794.c4685345244@nixpkgs.nixlore.dev>
In-Reply-To: <488794@nixpkgs.nixlore.dev>
References: <488794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488794#issuecomment-4685345244
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this issue to be more accurate. As it was originally written (inheriting `meta.position`) was wrong. Inheriting `meta.position` is mostly harmless as the `meta.position` attribute is ignored if set. The culprit is inheriting some specific magic attributes. 
https://github.com/NixOS/nixpkgs/blob/8a7ffffa77fc0dc36e73a971cd4ab5a743377137/pkgs/stdenv/generic/make-derivation.nix#L933-L941
