From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.celery
Date: Tue, 05 May 2026 10:30:15 +0000
Message-ID: <516582.c4378430802@nixpkgs.nixlore.dev>
In-Reply-To: <516582@nixpkgs.nixlore.dev>
References: <516582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516582#issuecomment-4378430802
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to trace this down to a high number of CPU cores used for the build, in this case this is expressed via the `--numprocesses=$NIX_BUILD_CORES` flag that is passed to pytest-xdist. Hydra set this to 24. On a host that defaults to 6 or 8 no test fails. I think we should just remove xdist in this case as it's leading to flaky tests.

cc @GaetanLepage @fabaff @SuperSandro2000 @sarahec for related PR #511212
