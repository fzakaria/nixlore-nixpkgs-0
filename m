From: "Mutasem-mk4" <Mutasem-mk4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-secret-bridge: init at 0.1.0
Date: Wed, 13 May 2026 22:44:40 +0000
Message-ID: <519627.c4445766185@nixpkgs.nixlore.dev>
In-Reply-To: <519627@nixpkgs.nixlore.dev>
References: <519627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519627#issuecomment-4445766185
X-GitHub-Login: Mutasem-mk4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I addressed the concrete package-expression comments in 7fa2b60ad5c9:

- switched from `rec` to `finalAttrs`
- changed the source selector to `tag = "v${finalAttrs.version}"`
- removed `with lib` and qualified the `lib` uses in `meta`

On the security/maturity concern: I understand the higher bar here. I would prefer to leave the PR open for a committer's second opinion, as you suggested, while keeping this PR limited to the standalone CLI package and not adding the NixOS module. If the conclusion is that it should incubate outside nixpkgs first, I can take that path.
