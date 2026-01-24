From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3: splices do not compose correctly
Date: Sat, 24 Jan 2026 10:27:17 +0000
Message-ID: <476822.c3794423440@nixpkgs.nixlore.dev>
In-Reply-To: <476822@nixpkgs.nixlore.dev>
References: <476822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476822#issuecomment-3794423440
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `buildPackages.python3.pythonOnBuildForHost.pythonOnTargetForTarget`
> 
> Are you saying this attribute is evaluated when (e.g) `pkgsCross.armv7l-hf-multiplatform.buildPackages.python3.pkgs.setuptools-rust` is evaluated? I'm not sure I understand why. In general I don't understand what should be the purpose of this attribute.

No, you need one more level of splicing in between, so e.g. `pkgsCross.armv7l-hf-multiplatform.buildPackages.python3.pkgs.bcrypt`. Notably this layer actually needs to come in through splicing (in order to get the shown composition), `pkgsCross.armv7l-hf-multiplatform.buildPackages.buildPackages.python3.pkgs.setuptools-rust` is the expected thing.
