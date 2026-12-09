From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.11] nixos/security.wrappers: deny more env vars
Date: Wed, 09 Dec 2026 07:36:45 +0000
Message-ID: <599671.r6255942832@nixpkgs.nixlore.dev>
In-Reply-To: <599671@nixpkgs.nixlore.dev>
References: <599671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599671#pullrequestreview-6255942832
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `OUTPUT_CHARSET` change is *technically* breaking, but considering this is basically the upstream glibc fix and necessary, i think we just have to do it.

Note glibc does this env scrubbing conditional on AT_SECURE auxval, while our wrapper does this unconditionally. This is fine, because we expect our wrappers to always run with extra privileges (caps or suid/sgid), always setting AT_SECURE in practice.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
