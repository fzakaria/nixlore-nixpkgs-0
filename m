From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver: add Testinfra support
Date: Fri, 25 Jul 2025 15:39:39 +0000
Message-ID: <428358.c3118754022@nixpkgs.nixlore.dev>
In-Reply-To: <428358@nixpkgs.nixlore.dev>
References: <428358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428358#issuecomment-3118754022
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pytest-testinfra facilities look interesting and valuable.

However, i suggest to not make `Machine` inherit from it but instead add a testinfra host object as a member to machine by composition. e.g. `machine.testinfra.file("/etc/foo")` (not sure what the best naming is).

The reason why i suggest that is that we get a somewhat messy signature of member methods and objects that mixes `Machine` and `testinfra.host.Host` matters.

In contrast, if the `testinfra.host.Host` capabilities were exposed via a member variable, they would also be nicer to document.

What do you think?
