From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages.frama-c-lannotate: init at 0.2.4
Date: Thu, 04 Dec 2025 16:37:10 +0000
Message-ID: <467858.c3613137906@nixpkgs.nixlore.dev>
In-Reply-To: <467858@nixpkgs.nixlore.dev>
References: <467858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467858#issuecomment-3613137906
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the fix is actually quite simple, just need to override frama-c to install ocaml library stuff so that findlib can detect them

i tried this locally and it builds fine

```nix
{
  lib,
  buildDunePackage,
  ocamlPackages,
  dune-site,
  fetchzip,
  framac,
}:

buildDunePackage (finalAttrs: {
  pname = "frama-c-lannotate";
  version = "0.2.4";

  src = fetchzip {
    url = "https://git.frama-c.com/pub/ltest/lannotate/-/archive/${finalAttrs.version}/lannotate-${finalAttrs.version}.tar.bz2";
    hash = "sha256-JoD2M3R3/DcUMt33QOvwqHg4eToCgjB8riKc09TWdyc=";
  };

  propagatedBuildInputs = [
    dune-site
    ((framac.override { inherit ocamlPackages; }).overrideAttrs {
      postInstall = ''
        dune install --prefix $out --libdir $OCAMLFIND_DESTDIR frama-c
      '';
    })
  ];

  meta = {
    description = "Lannotate plugin of Frama-C, part of the LTest suite";
    homepage = "https://frama-c.com/fc-plugins/ltest.html";
    license = lib.licenses.lgpl2;
    maintainers = with lib.maintainers; [ redianthus ];
  };
})
```

since you are already reporting this issue, i also want to mention that coq/rocq related pkgs have the same issue

i had to manually override like 10+ pkgs to use rocq-runtime with dune (btw rocq-core and rocq-runtime are both installed with rocq-core, maybe, just maybe we should pull some rocq stuff into ocaml namespace so that they could be used a little easier?)
