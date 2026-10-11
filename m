From: "jspdown" <jspdown@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redocly: 2.17.0 -> 2.46.0
Date: Sun, 11 Oct 2026 12:16:01 +0000
Message-ID: <550221.c6108920244@nixpkgs.nixlore.dev>
In-Reply-To: <550221@nixpkgs.nixlore.dev>
References: <550221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550221#issuecomment-6108920244
X-GitHub-Login: jspdown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bump! While looking into why this package was stuck on 2.17.0, I found that the auto-update is broken, so it might be worth fixing that too.

The package has no `passthru.updateScript`, so `r-ryantm` uses Repology to find new versions. On Repology the package is split into two projects:

- `redocly`: nixpkgs and AUR, both at 2.17.0
- `redocly-cli`: only Homebrew, at 2.62.1

From here I see 2 solutions. Either we:
- Ask Repology to merge `redocly-cli` into `redocly`. Then nixpkgs shows as outdated again and the bot picks it up. But we’d still depend on other distros updating first, and it could break again the same way.
- Add an update script:

```nix
passthru.updateScript = nix-update-script {
 extraArgs = [ "--version-regex" "@redocly/cli@(.*)" ];
};
```
The regex is needed because the upstream repo is a monorepo and also tags `@redocly/openapi-core`, `@redocly/respect-core`, etc.

@szlend I think option 2 is better, what do you think?
