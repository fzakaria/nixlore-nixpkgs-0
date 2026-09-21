From: "Qusic" <Qusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchPnpmDeps: add fetcherVersion 5
Date: Mon, 21 Sep 2026 20:57:01 +0000
Message-ID: <565315.c5767400879@nixpkgs.nixlore.dev>
In-Reply-To: <565315@nixpkgs.nixlore.dev>
References: <565315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565315#issuecomment-5767400879
X-GitHub-Login: Qusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have an example derivation that shows a case where the final store is not reproducible using `fetcherVersion = 4`?

@Scrumplex it's not a reproducibility issue but build failure (similar issues found in #501300, #537020). you can repro with the `pnpm_12_v5` test package added in this pr, by changing fetcher version to 4:

 ```text
   Running phase: fixupPhase
   jq: parse error: Expected another key-value pair at line 10, column 2
   builder failed with exit code 5
 ```

fetcher version 4 runs jq over every *.json under the store, including package payloads materialized in v11/links (which shouldnt be there anyway). in this case it's `@pnpm/npm-conf@3.0.3/lib/tsconfig.make-out.json` causing the jq error.
so it's not failing for every package but only when some package contains a non-json file with ext name .json (such as jsonc with comments), which cannot be processed by jq.
