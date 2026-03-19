From: "Flu" <Flu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune: 3.21.1 -> 3.22.1
Date: Thu, 19 Mar 2026 09:07:23 +0000
Message-ID: <501225.c4088747209@nixpkgs.nixlore.dev>
In-Reply-To: <501225@nixpkgs.nixlore.dev>
References: <501225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501225#issuecomment-4088747209
X-GitHub-Login: Flu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks ocaml-lsp. I think it needs a new version of ocaml-lsp to talk properly to Dune.

```
error: Cannot build '/nix/store/pm2w32h8jllb72blj4xs9r60b99wcgq6-ocaml5.4.1-ocaml-lsp-server-1.25.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gp33sib7hxgp6bj68zq4m7bdflia2j16-ocaml5.4.1-ocaml-lsp-server-1.25.0
       Last 25 log lines:
       >           is not compatible with type ('a, exn list) result
       >           Type Stdune.Exn_with_backtrace.t is not compatible with type exn
       >           File "otherlibs/dune-rpc/v1.mli", line 466, characters 9-71:
       >             Expected declaration
       >           File "fiber/src/fiber.mli", lines 168-169, characters 0-62:
       >             Actual declaration
       >        2. Modules do not match:
       >             Chan :
       >             sig
       >               type t = Chan.t
       >               val create : Lev_fiber_csexp.Session.t -> t
       >               val write : t -> Csexp.t list option -> unit Fiber.t
       >               val read : t -> Csexp.t option Fiber.t
       >               val stop : t -> unit Fiber.t
       >               val run : t -> unit Fiber.t
       >             end
       >           is not included in
       >             $T2 =
       >             sig
       >               type t
       >               val write : t -> Csexp.t list -> unit Fiber.t
       >               val close : t -> unit Fiber.t
       >               val read : t -> Csexp.t option Fiber.t
       >             end
       >
       For full logs, run:
         nix log /nix/store/pm2w32h8jllb72blj4xs9r60b99wcgq6-ocaml5.4.1-ocaml-lsp-server-1.25.0.drv
error: build of '/nix/store/5s48yisxzkc65qvxjdbq3pz3s00avyzz-ocaml5.4.1-dune-release-2.2.0.drv', '/nix/store/pm2w32h8jllb72blj4xs9r60b99wcgq6-ocaml5.4.1-ocaml-lsp-server-1.25.0.drv' failed
```
