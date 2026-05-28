From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 28 May 2026 11:26:00 +0000
Message-ID: <522703.c4563530858@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4563530858
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this changes existing build time FOD hashes. Just noticed this while upgrading a project to 26.05.

I suspect people will now have stale FOD hashes and they wouldn't notice since they are already cached and wont get invalidated. Invalidation of an FOD happens through two mechanisms: "hash" eval-value changes, or "name" eval-value changes.

I'm not sure if this was considered; But if this changes the build time hash, without changing the FOD eval-name. people and hydra has stale fod-derivations now.
