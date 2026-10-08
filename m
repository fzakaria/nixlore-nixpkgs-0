From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_12: 12.3.4 -> 12.9.0
Date: Thu, 08 Oct 2026 17:02:08 +0000
Message-ID: <566850.c6064974117@nixpkgs.nixlore.dev>
In-Reply-To: <566850@nixpkgs.nixlore.dev>
References: <566850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566850#issuecomment-6064974117
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @Scrumplex, it seems that this update caused the computed `pnpmDepsHash` when calling `fetchPnpmDeps` to change (at least for the `authelia` package).

And more problematically, it seems we now get different hashes between platforms (see https://github.com/NixOS/nixpkgs/pull/568805#issuecomment-6063032125, which I did not test personnally).

See my findings in https://github.com/NixOS/nixpkgs/issues/571789#issuecomment-6064823977.

Weirdly, I see that the nixpkgs-review runs done in this PR did not catch this. Maybe a bad cache reuse? (or I did something wrong in my testing, but I do not see what).
