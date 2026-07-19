From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm: 11.13.1 -> 11.15.0
Date: Sun, 19 Jul 2026 12:17:24 +0000
Message-ID: <543294.c5015677876@nixpkgs.nixlore.dev>
In-Reply-To: <543294@nixpkgs.nixlore.dev>
References: <543294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543294#issuecomment-5015677876
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant sounding change:

> Fixed pnpm install failing with ERR_PNPM_LOCKFILE_IS_SYMLINK when pnpm-lock.yaml is a symlink, as build sandboxes such as Bazel and Nix stage it https://github.com/pnpm/pnpm/issues/13073. Reading a lockfile through a symlink is allowed again, and an install that leaves the lockfile unchanged no longer rewrites it, so --frozen-lockfile no longer needs to write at all. Writing a changed lockfile through a symlink is still refused, as that would redirect the write onto the symlink's target.

I haven't experienced `ERR_PNPM_LOCKFILE_IS_SYMLINK` yet. Currently running nixpkgs-review on buildbox.
