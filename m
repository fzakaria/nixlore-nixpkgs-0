From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bleak: enable darwin build
Date: Thu, 30 Oct 2025 17:33:36 +0000
Message-ID: <456511.rc2478959103@nixpkgs.nixlore.dev>
In-Reply-To: <456511.rc2471398159@nixpkgs.nixlore.dev>
References: <456511@nixpkgs.nixlore.dev> <456511.rc2471398159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456511#discussion_r2478959103
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix b/pkgs/development/python-modules/pyobjc-framework-CoreBluetooth/default.nix

This is the documentation on tests I found: https://pyobjc.readthedocs.io/en/latest/dev/tests-coverage.html
Does `unittestCheckHook` work?
You might also need something like
```nix
preCheck = ''
  export PYTHONPATH="../pyobjc-core/Lib:$PYTHONPATH"
'';
