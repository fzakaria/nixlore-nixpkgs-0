From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: cannot combine override and withPackages
Date: Sun, 18 Oct 2026 15:36:46 +0000
Message-ID: <572268.c6251769052@nixpkgs.nixlore.dev>
In-Reply-To: <572268@nixpkgs.nixlore.dev>
References: <572268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/572268#issuecomment-6251769052
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is super unintuitive. If this pattern is supposed to be supported, can we make the first one work, and if not, can we make it fail more loudly?

I'll look into this next week. Ideally, we want to support as many override mechanisms as possible, which includes overlaying packages in `texlive.pkgs`. It may be not possible to support all mechanisms simultaneously.

After we remove the code for `texlive.combine`, we should be able to refactor texlive into something without nested attribute sets, say e.g. with `overrideScope` for replacing packages, so there will be better ways in the future.
