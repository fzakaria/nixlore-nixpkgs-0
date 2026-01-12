From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: change `format = "pyproject"/"other";` to `pyproject = true/false;`
Date: Mon, 12 Jan 2026 22:48:44 +0000
Message-ID: <479499.c3740863721@nixpkgs.nixlore.dev>
In-Reply-To: <479499@nixpkgs.nixlore.dev>
References: <479499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479499#issuecomment-3740863721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why `pyproject` need to be `inherited` in passthru?

Because (1) `mkPythonDerivation` sets and reads the `pyproject` attribute from/to `passthru` and (2) withPlugins' passthru takes from `buildbot.passthru` (which has pyproject true), but we want it to be false.
