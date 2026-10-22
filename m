From: "LashaKamadadze" <LashaKamadadze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sable-next-unwrapped, sable-next: init at 26.12.2
Date: Thu, 22 Oct 2026 13:20:13 +0000
Message-ID: <577286.c6341780207@nixpkgs.nixlore.dev>
In-Reply-To: <577286@nixpkgs.nixlore.dev>
References: <577286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577286#issuecomment-6341780207
X-GitHub-Login: LashaKamadadze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs has `meta.problems` for this now. A `removal` problem warns users by default (a `deprecated` one is silent unless they opt in), and `gemini-cli` uses it the same way. I've added one to `sable-unwrapped`, which `sable` inherits:
```
evaluation warning: Package 'sable-unwrapped-1.22.11' […] has the following problem: removal: Sable 1 is no longer maintained upstream and has been succeeded by Sable 2, packaged as sable-next. Sable 2 migrates Sable 1 sessions on first start, see the migration notes before switching. (https://github.com/SableClient/Sable#readme, https://git.sable.moe/SableClient/sable-next/src/branch/main/docs/v1-v2-migration.md)
```
The message quotes upstream's README ("Sable Legacy is no longer actively maintained"). It doesn't change the derivation, so nothing rebuilds. If you'd prefer it quieter, `kind = "deprecated"` would only show for users who opt in.
