From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Thu, 26 Feb 2026 10:48:13 +0000
Message-ID: <488068.c3965783386@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3965783386
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your research on it @diogotcorreia!

> It might take a while for a potential fix to propagate to downstream apps. Should we pin those to pnpm 10.29.2 and upgrade pnpm to 10.30.1 everywhere else?

I think we should first try to [update to 10.29.2](https://github.com/NixOS/nixpkgs/pull/494320), it already has a special change for prisma due to a pnpm change and we don't jump many versions in a single PR.

Then try to update to the latest pnpm globally and either pin broken packages to 10.29.2 or patch them (or electron) to work with newer pnpm. I'm not sure how to find all broken packages, they malfunction at runtime rather than throwing errors during build :/
Waiting a few days for the electron fix before we start acting on it should be fine.
