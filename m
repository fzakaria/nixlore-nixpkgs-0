From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oxcaml: init at 5.2.0+ox
Date: Fri, 20 Nov 2026 22:35:14 +0000
Message-ID: <560591.c7052274828@nixpkgs.nixlore.dev>
In-Reply-To: <560591@nixpkgs.nixlore.dev>
References: <560591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560591#issuecomment-7052274828
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this build? I get the following error during the installation of menhir:
> 
> > ln: failed to create symbolic link './lib': File exists

Should be good now!

```
  --- a/pkgs/by-name/ox/oxcaml/package.nix   (65a1c1f2e7b8)
  +++ b/pkgs/by-name/ox/oxcaml/package.nix   (45875976067d)
  @@
           postInstall = ''
  -          ln -s ${menhirLib}/lib/ocaml/*/site-lib/menhirLib $out/lib/
  +          mkdir -p $out/lib
  +          ln -s ${lib.getDev menhirLib}/lib/ocaml/*/site-lib/menhirLib $out/lib/
           '';
```
