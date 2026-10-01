From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: {h,ste}elix: Haskell grammar causes heap corruption
Date: Thu, 01 Oct 2026 13:46:44 +0000
Message-ID: <569011.c5932763538@nixpkgs.nixlore.dev>
In-Reply-To: <569011@nixpkgs.nixlore.dev>
References: <569011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569011#issuecomment-5932763538
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both the solutions are good to me but I prefer the second one, we may open a proper PR upstream and then fetch it with `fetchpatch`. The only issue I see doing this is that the script locking grammars in `grammars.json` uses the unpatched source I believe, so we need to somehow work around this, see [here](https://github.com/NixOS/nixpkgs/blob/3d23ea05a8a3be3f078845c2753af10cef80e1a5/pkgs/by-name/he/helix/update.sh#L26).
