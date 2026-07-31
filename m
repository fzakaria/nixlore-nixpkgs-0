From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pnpm_12: init at 12.3.4
Date: Fri, 31 Jul 2026 15:51:20 +0000
Message-ID: <547612.c5144801379@nixpkgs.nixlore.dev>
In-Reply-To: <547612@nixpkgs.nixlore.dev>
References: <547612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547612#issuecomment-5144801379
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I attempted to switch immich over to pnpm 12 (the stores are supposed to be compatible), and ultimately I wasn't able to yet:

- I had to add nodejs-slim to the path of `fetch-pnpm-deps`, as pnpm 12 no longer "bundles" node; I kept the same passthru pattern, but I'm open to suggestions
- The new CLI was breaking because of empty `HTTP{,S}_PROXY` env variables. I added a quick fix for testing, but opened an issue upstream: https://github.com/pnpm/pnpm/issues/13533
- The hash has changed due to the SQL file again; it appears to be related to whitespace changes, probably due to how rust writes to the sqlite db? Not sure if we care, given it's a major version bump anyway
- I couldn't get `pnpmConfigHook` to run yet, it's failing due to missing CA certs (even though it's using `--offline`, so I might need to file another issue upstream). I'll keep investigating; **EDIT:** Seems related to https://github.com/seanmonstar/reqwest/issues/2988 **EDIT 2:** Opened https://github.com/pnpm/pnpm/issues/13588

PS: keeping the fixup commits so that it's easier to see the changes
