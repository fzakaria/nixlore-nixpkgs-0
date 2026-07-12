From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 12 Jul 2026 22:46:10 +0000
Message-ID: <490985.c4953076637@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-4953076637
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased on master to resolve merge conflicts.

To help with the review process, I created a truth table for the different configuration methods. Please use this as a reference when checking the assertion and option default logic.


- False: cannot be used with other options defined (i.e. the default evaluates to unset)
- True: can be used with other options defined
- Default: Needs to be left at default value with other options defined


install.file | install.settings | routing.file | routing.settings | routing.extraFiles | routing.dir
-- | -- | -- | -- | -- | --
True | False | False | False | False | False
Default | True | True | False | False | False
Default | True | Default | True | True (Merged) | False
Default | True | False | False | True | True
