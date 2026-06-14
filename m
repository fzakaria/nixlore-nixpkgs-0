From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp: 20260107.1 -> 20260526.0
Date: Sun, 14 Jun 2026 19:47:58 +0000
Message-ID: <528855.c4702857841@nixpkgs.nixlore.dev>
In-Reply-To: <528855@nixpkgs.nixlore.dev>
References: <528855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528855#issuecomment-4702857841
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any benefit besides people being able to use the newer `abseil` package earlier?

That's basically it. But the idea is also to separate concerns.
Adding the new version (ensuring it builds etc.) is one thing. Bumping the default `abseil-cpp` alias is another. So I'd rather have two PRs.



> It seems like a lot of packages are just using `abseil-cpp` without a specific version, so most wouldn't be updated if I added the new package straight to `master` right?

Exactly. That's why you can target `master` for introducing `abseil-cpp_202605` (basically 0 rebuild). Then switching the default `abseil-cpp` alias (one-line change) should target `staging`.
