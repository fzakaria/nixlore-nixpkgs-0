From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: don't pull qtbase into cross-compiled builds
Date: Thu, 05 Feb 2026 16:16:05 +0000
Message-ID: <487060.r3758096712@nixpkgs.nixlore.dev>
In-Reply-To: <487060@nixpkgs.nixlore.dev>
References: <487060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487060#pullrequestreview-3758096712
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi @eryngion, and thanks for your contribution!

I did some tests, on my `x86_64-linux` machine:

- [x] `v4l-utils` yields the same derivation hash as before
- [x] `libv4l` yields the same derivation hash as before
- [x] `pkgsCross.aarch64-multiplatform.v4l-utils` builds without error
- [x] `pkgsCross.aarch64-multiplatform.libv4l` builds without error

I can't test those cross-compiled packages, unfortunatelly, but I expect them to work.

I approve this pull request being merged.

It is good that you picked `staging` as the target branch, since `v4l-utils` usually causes mass rebuild.  However, in this case, only cross-compilation is affected, so I suggest to retarget the pull request to `master`.  Please have a look at https://github.com/NixOS/nixpkgs/blob/00c21e4c93d963c50d4c0c89bfa84ed6e0694df2/CONTRIBUTING.md#rebasing-between-branches-ie-from-master-to-staging, as changing the target branch can lead to a mess if not done right.
