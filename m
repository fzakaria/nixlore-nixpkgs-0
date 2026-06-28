From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] python3Packages.mlflow: 3.12.0 -> 3.14.0
Date: Sun, 28 Jun 2026 23:25:53 +0000
Message-ID: <536132.c4827731392@nixpkgs.nixlore.dev>
In-Reply-To: <536132@nixpkgs.nixlore.dev>
References: <536132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536132#issuecomment-4827731392
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to revisit the decision to build this from a wheel instead of source. The wheel is being built "[because] the GitHub source tree no longer shipping the pre-built JS UI bundle" #519345. But this is causing issues with the build and patch process.

We can build `mlflow-server` from its source root in `mlflow` and copy the bundle wherever it needs to go.
