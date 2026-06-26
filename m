From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccgo: fails to build in 26.05
Date: Fri, 26 Jun 2026 13:17:31 +0000
Message-ID: <535606.c4809935676@nixpkgs.nixlore.dev>
In-Reply-To: <535606@nixpkgs.nixlore.dev>
References: <535606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535606#issuecomment-4809935676
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Build failure` issue template would've included a section for you to look for & link a failing Hydra build: https://hydra.nixos.org/build/332096756

Snippet of the actual error:

https://github.com/user-attachments/assets/087225af-8d25-4c3f-b277-ee68443abd7c

---

> perhaps the package should just be removed (doesn't build + no maintainer ...).

Other `gccgo` versions, and the aarch64-linux version of `gccgo`, seem to build fine:

https://github.com/user-attachments/assets/cbf30ef4-2470-47f2-b497-8e42b46be0cf

I can also personally confirm that `gccgo` builds fine on `powerpc64-linux`. I don't see any need for the package to be removed, just the need for someone to spend some spoons to look into this…

Build history on trunk: https://hydra.nixos.org/job/nixpkgs/unstable/gccgo.x86_64-linux
First failing build (propagated from staging-next): https://hydra.nixos.org/build/321301309
Nixpkgs diff: https://github.com/nixos/nixpkgs/compare/cfc7362bb440617087991441e3dff12d7b0311b9...a08b6de82ad73606b550b3c556cad3d3aa24d04e

---

Edit: I'd also like to not see it get dropped for other reasons: While it lacks behind in language support, `gccgo` supports platforms that `go` doesn't / effectively doesn't.
