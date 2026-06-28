From: "karlbeecken" <karlbeecken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome-device-builder: init at 1.6.1
Date: Sun, 28 Jun 2026 14:14:41 +0000
Message-ID: <535285.c4826360379@nixpkgs.nixlore.dev>
In-Reply-To: <535285@nixpkgs.nixlore.dev>
References: <535285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535285#issuecomment-4826360379
X-GitHub-Login: karlbeecken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the underlying issue might be that `python314Packages.esphome` depends on `platformio`, which resolves to `platformio-core` on darwin, which is pinned to the default (3.13) python interpreter. This causes a mismatch of the pio and esphome python versions for the 3.14 build. On linux, it resolves to `platformio-chrootenv`, which is just a buildFHSEnv, so the error doesn't appear there. I couldn't validate it yet, but will probably also fail at runtime on linux, just the build might succeed.

In general, I am not sure why platformio is packaged this way right now. If it would just be a normal pythob package in `pkgs/development/python-modules/platformio/` without the `python3.override`, this should not appear. But I guess this is out of scope for this PR here.

But for now this failure could be avoided by disabling the package when a mismatch of esphome and pio python envs is detected, e.g. by adding `disabled = python.pythonVersion != platformio-core.python.pythonVersion;`
