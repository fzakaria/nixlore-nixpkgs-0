From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.findlib: drop compiler references from built closures
Date: Mon, 22 Jun 2026 10:36:57 +0000
Message-ID: <534051.c4767390626@nixpkgs.nixlore.dev>
In-Reply-To: <534051@nixpkgs.nixlore.dev>
References: <534051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534051#issuecomment-4767390626
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since this will already trigger a mass rebuild why not enable structuredAttrs in dune build support as well ;)

ref https://github.com/NixOS/nixpkgs/issues/205690

also there's

```console
ocamlformat> Running phase: buildPhase
ocamlformat> Warning: Cache directories could not be created: Permission denied; disabling
ocamlformat> cache
ocamlformat> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
ocamlformat> created
ocamlformat> Running phase: installPhase
ocamlformat> Warning: Cache directories could not be created: Permission denied; disabling
ocamlformat> cache
ocamlformat> Hint: Make sure the directory /homeless-shelter/.cache/dune/db/temp can be
ocamlformat> created
```

maybe we can also set `env.DUNE_CACHE = "disabled"` unconditionally
