From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.hypothesis: Fix CI=1 leaking into nix-shell invocations.
Date: Sat, 27 Jun 2026 12:18:59 +0000
Message-ID: <535822.c4817434553@nixpkgs.nixlore.dev>
In-Reply-To: <535822@nixpkgs.nixlore.dev>
References: <535822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535822#issuecomment-4817434553
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst That does not seem like a proper solution though. Any such "am I in CI?" variable could be equally used by other packages such as `tqdm_loggable` to activate _their_ CI behaviour (which we don't want for normal interactive runs). For example, if we use `bamboo.buildKey=1` here, it will break other packages once they also extend their CI check by `bamboo.buildKey=1`.

It seems wrong to achieve the desired goal ([`suppress_health_check=[HealthCheck.too_slow],`](https://github.com/HypothesisWorks/hypothesis/blob/v6.155.7/hypothesis/src/hypothesis/_settings.py#L1216C5-L1217C1)) by claiming that the whole Python environment is running under CI, when it isn't.

Shouldn't we better do either of:

* Patch/PR a `hypothesis`-specific variable into that `_CI_VARS` list, such as `PYTHON_HYPOTHESIS_IN_CI`?
* Make its runtime also respect `HYPOTHESIS_PROFILE=ci`, e.g. copy [this code](https://github.com/HypothesisWorks/hypothesis/blob/7428f5e807e49f32aa3c48c37ed9a64380af90dd/hypothesis/tests/common/setup.py#L92C1-L92C70) to e.g. [here](https://github.com/HypothesisWorks/hypothesis/blob/v6.155.7/hypothesis/src/hypothesis/_settings.py#L1224)?
