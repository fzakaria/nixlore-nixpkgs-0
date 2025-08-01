From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Fri, 01 Aug 2025 00:06:47 +0000
Message-ID: <428377.c3141687349@nixpkgs.nixlore.dev>
In-Reply-To: <428377@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#issuecomment-3141687349
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @emilazy While some packages don't really use this, packages with user interface (CLI, WebUI, etc) might display version string, and it will show the template instead of the actual version. While we could fix this package by package as we currently do, I agree with @roberth's [comment](https://discourse.nixos.org/t/fetchfromgithub-and-the-versioneer-fixing-source-reproducibility/66539/4) that this warrants a more generic fix.

But there’s nothing stopping us only implementing the raw fetch inside `fetchFromGitHub` and doing the `export-subst` stuff as a hook outside of the FOD, to avoid having to keep byte‐stability for all eternity, right?

(Even then I’d prefer to wait to see if anything warrants it – we already do a lot of patching of packages for bad version checks and it’s not clear to me this would be a meaningful additional burden – but it wouldn’t have the serious issues of putting more logic in FODs, something we’re trying to get away from as it keeps causing us issues.)
