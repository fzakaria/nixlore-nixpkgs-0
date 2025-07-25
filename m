From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 25 Jul 2025 18:34:33 +0000
Message-ID: <428377.c3119932564@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#issuecomment-3119932564
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we know for sure that we need the processing logic? Most things don’t use this and will build fine from a Git clone, which is what fetching the tree with no post‐processing would give us. We could have a separate hook, that runs outside the FOD (and is therefore not such a compatibility risk), but reuses information from `fetchFromGitHub`, if we find some things really need the substitutions. Just having the logic to fetch the tree seems like a better approach for now to me.
