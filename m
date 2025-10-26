From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: add shebang fixup hook
Date: Sun, 26 Oct 2025 16:47:47 +0000
Message-ID: <449340.c3448689131@nixpkgs.nixlore.dev>
In-Reply-To: <449340@nixpkgs.nixlore.dev>
References: <449340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449340#issuecomment-3448689131
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is my analysis of the problem:
Adding the hostPlatform python to buildInputs does not help because the installed python scripts already have the buildPlatform python as interpreter before fixupPhase. As a result patchShebang does not fix these shebangs.
The culprit is https://github.com/pypa/installer which creates the scripts in pypaInstallHook with sys.executable as shebang, which is wrong in the cross case. The solution I would favor is to take this patch https://github.com/pypa/installer/pull/258 so that the interpreter for installed scripts can be customized and then modifying pypaInstallHook to pass the hostPlatform python with the flag.

I did this locally and could build  pkgsCross.aarch64-multiplatform.python3Packages.pytest. If that sounds good to you I can open a PR.
