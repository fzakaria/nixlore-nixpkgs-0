From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Contract for files containing secrets
Date: Fri, 13 Mar 2026 14:41:02 +0000
Message-ID: <495303.c4055649546@nixpkgs.nixlore.dev>
In-Reply-To: <495303@nixpkgs.nixlore.dev>
References: <495303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495303#issuecomment-4055649546
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if propagation seems mostly about defaults, i tried checking if we could just have like a `contracts.fileSecrets = types.submodule ...`, then from places wanting the defaults in there, like `services.stash` here, just kinda merge them in by like `lib.recursiveUpdate contracts.fileSecrets <defaults>`.
it seems tho that `types.submodule` does process its submodule in a few places, so proper propagation would require to them to be in from the `types.submodule` call, as was done in #485453.
