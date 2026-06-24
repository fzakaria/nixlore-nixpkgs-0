From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Wed, 24 Jun 2026 10:12:14 +0000
Message-ID: <534051.c4788158523@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4788158523
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To disable bin-annot you can do `(env (_ (bin_annot false)))` in the top level `dune` file. 

However this will mean that editor support from consumers will not be able to jump to definition. Consumers like `ocaml-index`, `odoc` and likely `merlin` will break with the `.cmt/.cmti` files misisng. This is something to keep in mind.

I would probably prefer if this was an opt-in option allowing people to disable cmt files from being installed in dune builds. (The compiler already installs its own I believe). That way most users who enjoy editor support aren't affected, and those who wish to have leaner closures have the option to configure it.
