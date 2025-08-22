From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.05] radicle-node: use canonical release reference, add updateScript, modernize, adopt
Date: Fri, 22 Aug 2025 23:09:36 +0000
Message-ID: <435999.c3215919112@nixpkgs.nixlore.dev>
In-Reply-To: <435999@nixpkgs.nixlore.dev>
References: <435999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435999#issuecomment-3215919112
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`versionCheckHook` executes `radicle-node` instead of `rad` because #412768 hasn't been backported to 25.05. Unlike `rad`, `radicle-node --version` fails if the `HOME` env var is not set. Setting `versionCheckProgram` here, so we always run `rad` instead of `radicle-node`.
