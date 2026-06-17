From: "DESPsyched" <DESPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kafka-python: re-init at 2.3.2
Date: Wed, 17 Jun 2026 09:47:52 +0000
Message-ID: <441688.c4728351805@nixpkgs.nixlore.dev>
In-Reply-To: <441688@nixpkgs.nixlore.dev>
References: <441688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441688#issuecomment-4728351805
X-GitHub-Login: DESPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cc @drupol who's the maintainer of swh-export, the only package using pytest-kafka

It looks like `swh-export` never explicitly depended on `pytest-kafka` (the Git history has no mention of it), and may have been added to supply in the transitive dep tree somewhere. Assuming the tests pass, we should be able to drop the dependency from `swh-export` and the package itself.

If not, we should at least set `meta.knownVulnerabilities`
