From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cups3: Init Module and Packages
Date: Fri, 03 Jul 2026 08:47:04 +0000
Message-ID: <537916.r4624334445@nixpkgs.nixlore.dev>
In-Reply-To: <537916@nixpkgs.nixlore.dev>
References: <537916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537916#pullrequestreview-4624334445
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not looking at the code yet, something very weird is going on with the commit ordering. You have states in between that fail to eval, which will be exceedingly irritating should anyone have to bisect stuff in the future.

Typical ordering is:
- package additions (one commit per new package, ordered according to the dependency tree)
- module additions (one commit per new module - including module registration in the module init commits, ordered according to the dependency tree)
- test additions (one commit per new test - including registration)
- add tests to package `passthru.tests`
