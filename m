From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: disable NUMA test-case
Date: Fri, 15 Aug 2025 05:57:48 +0000
Message-ID: <432495.c3190718477@nixpkgs.nixlore.dev>
In-Reply-To: <432495@nixpkgs.nixlore.dev>
References: <432495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432495#issuecomment-3190718477
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says a1ab3bdb47f16cd1e96e0112e6a2f5a51b184bba `postgresql_18: disable NUMA test-case` broke `postgresql_14` build in `staging` as:

```
substituteStream() in derivation postgresql-14.18: ERROR: pattern numa doesn't match anything in file 'src/test/regress/parallel_schedule'
```
