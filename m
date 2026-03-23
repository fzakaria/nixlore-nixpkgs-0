From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.malfunction: init at 0.7.1
Date: Mon, 23 Mar 2026 15:14:17 +0000
Message-ID: <501182.c4111402119@nixpkgs.nixlore.dev>
In-Reply-To: <501182@nixpkgs.nixlore.dev>
References: <501182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501182#issuecomment-4111402119
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for taking all the reviews into account! I'm not completely sure about this part:

```nix
  buildInputs = [
    ocaml
    findlib
    zarith
    ppx_optcomp
    cppo
  ];
  nativeBuildInputs = [
    ocaml
    cppo
    findlib
  ];
```

I suspect some of them are not required and some could be moved to  `propagatedBuildInputs`.

EDIT: I also think you need to restrict the OCaml version as malfunction does not work on OCaml 5.

Apart from this, it looks good to me. cc @vbgl who may have more to say on the PR and who could merge your PR otherwise (I don't have the rights to do so).
