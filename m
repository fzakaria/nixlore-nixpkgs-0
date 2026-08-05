From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-client: init at 26.7.0
Date: Wed, 05 Aug 2026 21:55:16 +0000
Message-ID: <506686.r4868989474@nixpkgs.nixlore.dev>
In-Reply-To: <506686@nixpkgs.nixlore.dev>
References: <506686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506686#pullrequestreview-4868989474
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think many of the problems you were stating in the comments below are because you are using the electron provided by nixpkgs but actual also builds its own version with fuses. Currently you do build that and add it to the package but actually never use it in makeWrapper. So actual doesn't actually seem to require any of this, it might be a good idea to just use the nixpkgs provided electron always and never even build the custom electron.

Theoretically we could also use the bundeled version but that would mean the package gets a lot larger for no apparent benefit (please correct me if that is wrong and there is a benefit to the one built by actual).
