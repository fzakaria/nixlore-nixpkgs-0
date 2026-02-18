From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextflow: 24.08.0-edge -> 25.10.2
Date: Wed, 18 Feb 2026 06:24:36 +0000
Message-ID: <479574.c3918972163@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574#issuecomment-3918972163
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mulatta On a seconde thought, I have create yet another [branch](https://github.com/NixOS/nixpkgs/compare/master...rollf:nixpkgs:nextflow-env-bash) that fixes the tracing problem in a better way. I think we should go with this approach and did my draft PR from above.

(N.B.: The problem with tracing is that one wants to use `${bash}/bin/bash` when tracing but without docker and one does _not_ want to use `${bash}/bin/bash` when tracing but _within_ docker. These are configurations that are not known during compile time (when we patch) so a simple `--replace-fail` doesn't work. In the branch I mentioned above, I opted to go for `/usr/bin/env -S bash` because I believe we will not find a single system where this will not work.)
