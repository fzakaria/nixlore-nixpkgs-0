From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-connector-odbc: fix install phase
Date: Tue, 29 Sep 2026 06:54:52 +0000
Message-ID: <567881.c5885242919@nixpkgs.nixlore.dev>
In-Reply-To: <567881@nixpkgs.nixlore.dev>
References: <567881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567881#issuecomment-5885242919
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> sqlite-connector-odbc, or unixodbcDriver.sqlite every-time trying to switch they break. Was trying to rewrite the installer. Checked on my local/github-runner, and it is successful to make the installer working.

installer are working now with my overlay just that
The previous `installTargets = [ "install-3" ]` approach was not usable because it resulted in build failures and cache failures. This change replaces that install target with an explicit `installPhase` so the package can build and produce the expected output.

That said, I’d appreciate a review from someone familiar with Nixpkgs ODBC packaging to verify that the manually recreated install layout is complete and matches what the driver expects at runtime.
