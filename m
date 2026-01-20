From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Tue, 20 Jan 2026 11:22:24 +0000
Message-ID: <477208.rc2707928440@nixpkgs.nixlore.dev>
In-Reply-To: <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.patch.de48b6a845e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2707928440
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix

The error message mentions `buildPythonPackage` and `buildPythonApplication`, but it also catches passing `stdenv` to `overridePythonAttrs`.

Ideally, we'd make this a smart warning that knows which function the user was using to incorrectly supply `stdenv`. I can't think of a sane way to handle that though.

I'm not suggesting we reword the warning to mention all three funtions, as that would quickly get rather verbose. I think this is out-of-scope for this PR anyway, as I _think_ `overrideStdenvCompat` already handled `overridePythonAttrs`?
