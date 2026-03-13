From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.kernels.linux_zen
Date: Fri, 13 Mar 2026 16:55:03 +0000
Message-ID: <498620.c4056553873@nixpkgs.nixlore.dev>
In-Reply-To: <498620@nixpkgs.nixlore.dev>
References: <498620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498620#issuecomment-4056553873
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like its caused by https://github.com/NixOS/nixpkgs/commit/b215ccdf1cc7a8d87167fb775097ffa738a888fe#diff-764a10a0418846e85912fafd206b2502db65dbbd8c59adc0532b50d05c438d21R1381-R1389 although I have no idea why nixos-unstable is not affected.

After overriding the config locally to add `PREEMPT_LAZY = lib.mkOverride 90 no;` it appears to be building again.
