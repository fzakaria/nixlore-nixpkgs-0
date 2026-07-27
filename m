From: "kataokatsuki" <kataokatsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross-compilation
Date: Mon, 27 Jul 2026 05:40:44 +0000
Message-ID: <546154.c5087669842@nixpkgs.nixlore.dev>
In-Reply-To: <546154@nixpkgs.nixlore.dev>
References: <546154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546154#issuecomment-5087669842
X-GitHub-Login: kataokatsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retargeted to `master`. The eval reports `Rebuild: linux 0, darwin 0` because the
change is byte-for-byte identical for native builds — `pythonOnBuildForHost` is
`python` itself when buildPlatform equals hostPlatform — so this does not need
the staging workflow.

Before the rebase, ofborg built both `nodejs-slim` and
`pkgsCross.aarch64-multiplatform-musl.nodejs-slim` successfully on x86_64-linux,
which confirms the cross build failure reported in #543641 is fixed.
