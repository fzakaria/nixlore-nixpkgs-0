From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-25.05] treewide: pytestFlagsArray -> enabledTestPaths (trivial)
Date: Sun, 31 Aug 2025 18:08:59 +0000
Message-ID: <438727.c3240313919@nixpkgs.nixlore.dev>
In-Reply-To: <438727@nixpkgs.nixlore.dev>
References: <438727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438727#issuecomment-3240313919
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it would break existing user-side overriding of `pytestFlagsArray`. Even though `pytestFlagsArray` is already deprecated on the stable branch, there's no workaround when overriding.
>
> Could you elaborate in which way this would break? I can't come up with a case my self on the spot.

If a user tries to read/remove some of the `pytestFlagsArray` flags when overriding with `<pkg>.overridePythonAttrs` or `<pkg>.overrideAttrs`, such overriding would fail after this transition.

As we don't promise the stability of the `<pkg>.overrideAttrs` interface, such change is totally fine on the `master` branch. I'm not sure if the same rule applies to the release branch.
