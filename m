From: "ryota2357" <ryota2357@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mo-viewer: 1.6.9 -> 1.8.0
Date: Tue, 01 Dec 2026 03:26:15 +0000
Message-ID: <581409.rc4748852743@nixpkgs.nixlore.dev>
In-Reply-To: <581409.rc4739699242@nixpkgs.nixlore.dev>
References: <581409@nixpkgs.nixlore.dev> <581409.rc4739699242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581409#discussion_r4748852743
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mo-viewer/package.nix b/pkgs/by-name/mo/mo-viewer/package.nix

As I [suggested this part](https://github.com/NixOS/nixpkgs/pull/581409#issuecomment-6554025474), I will answer.

These patches are only for the `frontend` build. The outer Go build doesn't use these files (`package.json`, `pnpm-lock.yaml`), so that's why I scoped the patching to `frontend` and left the outer `src` as upstream.

That said, applying them to the outer `src` would work equally well, so I'm fine with that approach too if you prefer it.

(Note that, applying outer derivation's `postPatch` doesn't work because `frontend` and its `pnpmDeps` take the `src` directly.)
