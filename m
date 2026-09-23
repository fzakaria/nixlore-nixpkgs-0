From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.5
Date: Wed, 23 Sep 2026 13:26:51 +0000
Message-ID: <566176.c5795694932@nixpkgs.nixlore.dev>
In-Reply-To: <566176@nixpkgs.nixlore.dev>
References: <566176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566176#issuecomment-5795694932
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For whoever picks this up: the fetchPnpmDeps side of this is being fixed in #565315 ("fetchPnpmDeps: add fetcherVersion 5"), which stops archiving the virtual store under v11/links and therefore stops running jq over package-internal JSONC. Once that lands, this bump should be able to move to pnpm_12 with fetcherVersion = 5; the pnpm 12 pnpmDeps hash measured for v3.8.5 is sha256-aZqEWUae1seSapIwjOa+mdj4yyMFrHc31XHx2tHKfVU= (identical on x86_64-linux and aarch64-linux). The rest of the change (electron_44, dropping the gulu modPostBuild workaround, regenerated set-pandoc-path.patch) is independent of the pnpm issue and still stands.
