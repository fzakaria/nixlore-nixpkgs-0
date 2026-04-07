From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Tue, 07 Apr 2026 00:47:13 +0000
Message-ID: <494583.c4195797588@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4195797588
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At time of writing there is just about a handful of examples in _nixpkgs_ where `CMAKE_POLICY_DEFAULT_*` is touched, so I'm not exactly confident this won't have any unintended side-effects.

Setting the policy to `NEW` still won't allow you to type the variable because it won't unset the previous value either way.

> _Edit_: this will be [obsolete by the next major version](https://github.com/ceph/ceph/commit/469d82a1f387f342797636fdfff84f570b22f928) btw

No, it won't, because the policy, in this situation, only has effect if the variable is not typed. If the variable is typed, it will not work, whether the policy is set to OLD or NEW. Looks like an upstream change is needed to properly handle this.

EDIT: To clarify further, setting the policy to NEW (or using a CMake minimum version greater than or equal to 3.21) has the effect that `-DSYSTEMD_SYSTEM_UNIT_DIR=...` (without a type) will also stop working. So a patch to fix this issue will definitely be needed for the next major.
