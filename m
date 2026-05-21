From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ovmf: refactor variants into package set
Date: Thu, 21 May 2026 15:57:42 +0000
Message-ID: <522698.c4510083449@nixpkgs.nixlore.dev>
In-Reply-To: <522698@nixpkgs.nixlore.dev>
References: <522698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522698#issuecomment-4510083449
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I am not a big fan of generic package factories. When I first started with Nixpkgs, Xen was a package factory and as a new contributor, it took me several months to untangle that mess and fix the derivation. It ended up completely unmaintained because of the sheer complexity in the generic builder's code. They're also a pain to migrate to `by-name`.

I think a better approach here is to improve the way we override `meta` attributes for OVMF and use the old implementation for `OVMF-cloud-hypervisor` that does not duplicate the entire derivation. We can also move `OVMFFull` as another override to `by-name` and then just move the main OVMF builder to `by-name`.
