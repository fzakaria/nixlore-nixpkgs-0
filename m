From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/scripts/haskell/exclude.nu: init
Date: Tue, 09 Sep 2025 19:32:28 +0000
Message-ID: <441204.c3272020797@nixpkgs.nixlore.dev>
In-Reply-To: <441204@nixpkgs.nixlore.dev>
References: <441204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441204#issuecomment-3272020797
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FWIW, `null` is treated as a package that is already available and satisfied by doing nothing by build inputs. So missing attribute > `null` for dropped things. Not sure if there are technical limitations preventing this here though.

Missing attribute has the problem that the generation of the whole expression of reverse dependencies needs to change - it can't take the package as an argument anymore etc. - that's quite invasive for cabal2nix, I think. Also it's really bad for visibility in hackage-packages, you can't grep for reverse dependencies anymore etc.
