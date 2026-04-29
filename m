From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openbao: declarative plugin does not work well with NixOS
Date: Wed, 29 Apr 2026 01:41:55 +0000
Message-ID: <513847.c4340277467@nixpkgs.nixlore.dev>
In-Reply-To: <513847@nixpkgs.nixlore.dev>
References: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847#issuecomment-4340277467
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per discussion in #513848 because you need both executable of the running version and updated version to [upgrade the plugins](https://openbao.org/docs/upgrading/plugins/), packaging the plugins and use `buildEnv` is actually not a good solution. It works for initial setups, however unfortunately it's still another state that need to be managed by hand even they are "declarative". Loading via OCI image is the way, which would be a problem with airgapped cluster.
