From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_rocmPackages_7.2.3_=E2=86=92_10.1?=
Date: Mon, 09 Nov 2026 03:54:59 +0000
Message-ID: <563157.c6731839718@nixpkgs.nixlore.dev>
In-Reply-To: <563157@nixpkgs.nixlore.dev>
References: <563157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563157#issuecomment-6731839718
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While waiting on https://github.com/NixOS/nixpkgs/pull/578136 I've looked a few other things:
- doing two stage llvm bootstrapping for general improvements (doesn't help with version specific patch issues from base llvm packaging)
- full builds with clr gpuTargets list updated to match [10.0 compatibility matrix](https://rocm.docs.amd.com/en/docs-10.0.0/compatibility/compatibility-matrix.html?fam=instinct&gpu=amd-instinct-mi355x&os=ubuntu&gfx=gfx950)

The full builds expose issues with hipblaslt and aotrition. 
- hipblaslt now ooms on a 64GB machine, first patch porting of current memory management patches aren't enough.
- aotrition runs into `g++: Argument list too long` right at the end of ~5 hour builds (not quite the same issue as https://github.com/NixOS/nixpkgs/pull/548791)
