From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sjmcl: init at 1.5.0
Date: Sun, 29 Nov 2026 10:27:20 +0000
Message-ID: <594593.rc4731007276@nixpkgs.nixlore.dev>
In-Reply-To: <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
References: <594593@nixpkgs.nixlore.dev> <594593.patch.adfc8ababacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594593#discussion_r4731007276
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sj/sjmcl/package.nix b/pkgs/by-name/sj/sjmcl/package.nix

We shouldn't hardcode another project's CurseForge API key as the default here, that can violate CurseForge's ToS and risk getting PrismLauncher's key rate-limited or revoked. Let's default this to `null` (e.g. `curseforgeApiKey ? null`) and only pass `--set-default SJMCL_CURSEFORGE_API_KEY ${lib.escapeShellArg curseforgeApiKey}` when it's non-null.
