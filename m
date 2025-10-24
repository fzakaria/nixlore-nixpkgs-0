From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: unconditionally add .override
Date: Fri, 24 Oct 2025 22:02:22 +0000
Message-ID: <455362.r3379020801@nixpkgs.nixlore.dev>
In-Reply-To: <455362@nixpkgs.nixlore.dev>
References: <455362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455362#pullrequestreview-3379020801
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a much better approach. Avoiding `(f ? override)` does indeed make `f` lazier.

> If `!(f ? override)` accessing `.override` of the returned function will[...]

We shouldn't need to worry about that edge-case, because `makeOverridablePythonPackage` is a private function that is always applied with a `callPackage` result, so `? override` will always be true.

With this in mind, the commit message could be shortened and put less emphasis on "we can't do (f?override)" and more emphasis on "we don't actually need to do it anyway"?

(I edited the PR description to match your revised approach)

SGTM overall, thanks!
