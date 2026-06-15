From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] fetchFromGitProvider: init from fetchFromGitHub's implementation
Date: Mon, 15 Jun 2026 13:28:51 +0000
Message-ID: <531707.r4497782364@nixpkgs.nixlore.dev>
In-Reply-To: <531707@nixpkgs.nixlore.dev>
References: <531707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531707#pullrequestreview-4497782364
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is an almost perfect refactor. Requesting changes for:

1. `private` in Gitea/Forgejo/Codeberg
2. `varPrefix` in Gitea/Forgejo/Codeberg
3. Lost rev/tag validation in one side of the git path. With a `fetchgit`-triggering arg (`fetchSubmodules`, `leaveDotGit`, `deepClone`, `forceFetchGit`, `sparseCheckout`) and neither rev nor tag, master threw a clear "requires one of either rev or tag" error; this PR silently fetches `HEAD` 😨
