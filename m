From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Wed, 24 Jun 2026 23:14:11 +0000
Message-ID: <532943.c4794418374@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4794418374
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MattSturgeon wrote:
> Is it test harnesses using deprecated features (if so, disabling tests or adding the environment variable is ok) or is it actual production code using deprecated features, and the tests are just covering that code?

1. Setting `env` only applies to *this* build and test; it's not propagated to the dependents. Anyone depending on the broken packages will will have to set it for themselves.
2. The `mlflow` core code is generating the error. (Hence the upstream bug)
3. The same is true of torchtune's `MLFlowLogger`. Since `torchtune` is no longer being maintained, I didn't file a bug.
4. Disabling the tests gives a clearer signal as to the visible failure.
