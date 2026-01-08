From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] apache-airflow: 2.10.5 -> 3.1.6
Date: Thu, 08 Jan 2026 13:03:23 +0000
Message-ID: <434461.c3723788869@nixpkgs.nixlore.dev>
In-Reply-To: <434461@nixpkgs.nixlore.dev>
References: <434461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434461#issuecomment-3723788869
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I turned this into an update of the existing package, split commits as much as I could, reverted cosmetic changes not required to keep the diff easier to review and removed unused dependencies (most notably the `fab` provider is *not* required, thus all the flask related dependencies and their overrides go away!).

Build-wise, I believe this is in a good shape now. However, I have not looked at the update scripts, yet, and these still need to be fixed:
- the main update script does not recreate the pnpm hashes,
- the provider script seems to miss a lot (all?) of `imports` - every provider only has their `get_provider_info` module listed, so the import checks are trivially passing and are not testing anything at all

It does build for me on aarch64-linux, aarch64-darwin and x86_64-linux. Did not test x86_64-darwin (and don't intend to).

@taranarmo could you review the heavily changed code I pushed? Would you also look into the provider update script? I'm sure you'll be quicker to fix that issue than me, since you seem to have spent some time with that script already and I didn't :)
