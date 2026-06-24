From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Wed, 24 Jun 2026 22:25:15 +0000
Message-ID: <532943.c4794166843@nixpkgs.nixlore.dev>
In-Reply-To: <532943@nixpkgs.nixlore.dev>
References: <532943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4794166843
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I said https://github.com/NixOS/nixpkgs/pull/532943#issuecomment-4753235231 I was assuming the deprecated usage was in Nixpkgs (e.g. in the package buildscripts), but now realising that the deprecated usage is in upstream code I question: 

Is it test harnesses using deprecated features (if so, disabling tests or adding the environment variable is ok) or is it actual production code using deprecated features, and the tests are just covering that code?

If it's the latter, then these programs would fail at runtime, where the environment variable is not set.

If it turns out these programs are using deprecated features at runtime, then those packages should be marked as broken in this PR.

There may also be similar issues in other packages that went unnoticed because they have less test coverage.
