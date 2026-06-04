From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Refactor rocq coq findlib
Date: Thu, 04 Jun 2026 16:37:19 +0000
Message-ID: <527251.c4624202408@nixpkgs.nixlore.dev>
In-Reply-To: <527251@nixpkgs.nixlore.dev>
References: <527251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527251#issuecomment-4624202408
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it work to replace these two lines:

https://github.com/NixOS/nixpkgs/blob/6b316287bae2ee04c9b93c8c858d930fd07d7338/pkgs/applications/science/logic/why3/default.nix#L6-L7

with the following?

```nix
  coqPackages,
  ocamlPackages ? coqPackages.coq.ocamlPackages,
```

Unless I'm mistaken, this would ensure that the same version of OCaml packages, and thus of findlib, is used to build both Why3 and Rocq, so in the end the same findlib gets propagated twice.
