From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: CVE-2025-8714 + CVE-2025-8715
Date: Fri, 15 Aug 2025 07:51:52 +0000
Message-ID: <433756.c3190874033@nixpkgs.nixlore.dev>
In-Reply-To: <433756@nixpkgs.nixlore.dev>
References: <433756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433756#issuecomment-3190874033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the backup test, we are comparing two dumps of the database. The `.sql` files are expected to be exactly the same:

https://github.com/NixOS/nixpkgs/blob/b4516d45cfdf4b37c1643eafcefe8620896a8aeb/nixos/tests/postgresql/postgresql.nix#L127-L130

With the fix for [CVE-2025-8714](https://www.postgresql.org/support/security/CVE-2025-8714/), they introduced a [`\restrict`](https://www.postgresql.org/docs/current/app-psql.html#APP-PSQL-META-COMMAND-RESTRICT) psql meta command. `pg_dump` seems to create random keys for this command, thus the comparison in our test fails. With a few changes in the test, I get this diff for the dump files:
```
< \restrict aWZ3xMixAq6bCzESY9O4eMnffesXHK0d18IqyAfCZuqPFXtqnBp9u9ZVO89xtMc
---
> \restrict 4tTxhowz3ucLITQFkng06WZUM0GajxPiIg4Dt3s1FNtgzYtIV9MHDv3P2iePjkH
30c30
< \unrestrict aWZ3xMixAq6bCzESY9O4eMnffesXHK0d18IqyAfCZuqPFXtqnBp9u9ZVO89xtMc
---
> \unrestrict 4tTxhowz3ucLITQFkng06WZUM0GajxPiIg4Dt3s1FNtgzYtIV9MHDv3P2iePjkH
46c46
< \restrict jWGHj2suBgSKcUROVhfVIJZ0vGzZfbWuad3DgCQMF7rkv31VM5A7vzEYv2oz24R
---
> \restrict hTb5dPXLKBWaUvqNWixgdmyH7yoZr5VvaZF0kyn0uArM2prvaRBdqAuCVbQ2zyN
67c67
< \unrestrict jWGHj2suBgSKcUROVhfVIJZ0vGzZfbWuad3DgCQMF7rkv31VM5A7vzEYv2oz24R
---
> \unrestrict hTb5dPXLKBWaUvqNWixgdmyH7yoZr5VvaZF0kyn0uArM2prvaRBdqAuCVbQ2zyN
79c79
< \restrict V9daRBLkGujDuUjzon9JmTALMHAzdKIGHisOtsFHozBowxHubIa5Tvuch5vyl6K
---
> \restrict YfYqOBEWO4PhHEjOM8eSRVJ28wCaiQOaJjXjh1lXHQxV20fSWETz8Wtk7L4HMqE
176c176
< \unrestrict V9daRBLkGujDuUjzon9JmTALMHAzdKIGHisOtsFHozBowxHubIa5Tvuch5vyl6K
---
> \unrestrict YfYqOBEWO4PhHEjOM8eSRVJ28wCaiQOaJjXjh1lXHQxV20fSWETz8Wtk7L4HMqE
```
This means that `.sql` dump files created by `pg_dump` are not reproducible anymore. That's quite annoying, but only relevant for our tests. Will look into a fix later, but this is uncritical for using the new versions.
