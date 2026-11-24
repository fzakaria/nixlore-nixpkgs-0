From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capstone: modernize
Date: Tue, 24 Nov 2026 10:49:57 +0000
Message-ID: <565405.c7129302362@nixpkgs.nixlore.dev>
In-Reply-To: <565405@nixpkgs.nixlore.dev>
References: <565405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565405#issuecomment-7129302362
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Final nit / question: I just learned that this hook exists (I was thinking about `testers.testMetaPkgConfig` when I wrote my review comment) and looked at the PR where you introduced it. There you added `inherit (finalAttrs) pkgConfigModules;` to `meta`, even to `clickhouse-cpp`, which didn't have that attribute before. Any reason to (not) do that here as well?

Comment on the side: maybe consider adding some output to the hook that also works when `NIX_DEBUG` is not set - I had a hard time figuring out if anything was happening at all (e.g. `versionCheckHook` also reports something on success).
