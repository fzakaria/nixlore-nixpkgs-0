From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octobot-bin: init at 2.1.1
Date: Fri, 24 Apr 2026 05:30:25 +0000
Message-ID: <507545.r4168090257@nixpkgs.nixlore.dev>
In-Reply-To: <507545@nixpkgs.nixlore.dev>
References: <507545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507545#pullrequestreview-4168090257
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs!

First of all make sure to read [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

You will notice that maintainer commit should go first, so please rebase to precede all the other commits. 
And would be nice to fixup the rest into a single `octobot-bin: init at 2.1.1`.

You can run 
```sh
BASE=$(git rev-parse 6ca21a16d43c^) && \
git reset --hard "$BASE" && \
git cherry-pick aff6bec664d4 && \
git cherry-pick -n 6ca21a16d43c && \
git cherry-pick -n ee098fa72107 && \
git cherry-pick -n 02377645382a && \
git cherry-pick -n 88c22997bd7f && \
git cherry-pick -n 46df0d4011da && \
git cherry-pick -n bf52115d898a && \
git commit -m "octobot-bin: init at 2.1.1"
```

---

Also, I think we should build these package from source. I saw on one of the other PRs that you tried to and didn't get it to build right, but that's not enough reason to not built it from source. I got it working, see [octobot/package.nix](https://github.com/iamanaws/nixpkgs/blob/pkgs/octobot/pkgs/by-name/oc/octobot/package.nix)

> [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package) Source-available software should be built from source where possible. Binary blobs risk supply chain attacks and vendored outdated libraries.

But we have some depencies blockers:

- clickhouse-connect is broken (https://github.com/NixOS/nixpkgs/pull/512984)
- ccxt is missing (https://github.com/NixOS/nixpkgs/pull/464708) 
- dbos is missing
- vadersentiment is missing

Also, some octobot specific packages are missing:
- starfish-protocol
- starfish-sdk
- starfish-server
- coingecko-openapi-client
- octobot-tulipy
- simplifiedpytrends


I have a brach with them already packaged if you want to use it, but you should be wiling to maintain them. [octobot-dependencies](https://github.com/iamanaws/nixpkgs/tree/pkgs/octobot-dependencies)

Here's a test branch with octobot building from source and launching just fine [pkgs/octobot](https://github.com/iamanaws/nixpkgs/tree/pkgs/octobot)

---

PS. Please stop closing and opening PRs for the same package, if you need help with something, please ask.
