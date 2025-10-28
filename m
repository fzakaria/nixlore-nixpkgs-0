From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Reapply "splice.nix: make pkgs splicedPackages"
Date: Tue, 28 Oct 2025 16:29:51 +0000
Message-ID: <456138.c3457397564@nixpkgs.nixlore.dev>
In-Reply-To: <456138@nixpkgs.nixlore.dev>
References: <456138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456138#issuecomment-3457397564
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Why does this change with this PR? That's not good, I think.

Actually it is fine, from this PR's perspective. The `mmseqs2` is even more cursed than expected: `pkgsStatic.zstd` is added to `nativeBuildInputs`, which means that it will use `pkgsStatic.zstd.__spliced.buildHost`, now that this is available. It was not spliced before, it is now because of 1093f4aa71ef5125d0c6bb479070e4c22db2b6bd that makes `pkgsStatic` spliced.
