From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.causal-conv1d: 1.5.2 -> 1.5.4, add rocm support
Date: Sun, 04 Jan 2026 16:37:18 +0000
Message-ID: <473094.c3708233588@nixpkgs.nixlore.dev>
In-Reply-To: <473094@nixpkgs.nixlore.dev>
References: <473094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473094#issuecomment-3708233588
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I'm aware, this package doesn't work without CUDA or ROCm, there is no CPU backend or similar.

Besides pulling in a ton of deps, I think having it default to CUDA or ROCm would mean that it expects torch to also support it, so it'd have to pull in `pkgsCuda/pkgsRocm.python3Packages.torch` which seems like unexpected behavior for the end-user

Are you sure marking it as broken wouldn't be simpler/clearer here?
Otherwise, does merging strictly require successful eval?
