From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Fri, 25 Sep 2026 19:33:33 +0000
Message-ID: <554125.c5838399551@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5838399551
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the options are:
- We backport the update, build succeeds. Then they activate the profile which completes succesfully but leaves the system in an unstable state which remains until a reboot or a rollback to the pre-update generation
- We backport the update, build succeeds but we block activation with `switchInhibitors`. Now people can't activate the new generation. This would be valid but definitely a breaking change to make.
- We don't backport the update, and as reported this causes build failures with unsupported kernels.

@DADA30000 that would probably be a good policy from the perspective of major releases tending to have regressions for users. But that doesn't solve the fact that currently it leaves the system in an unstable state.
