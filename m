From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm_11: init at 11.1.0
Date: Tue, 31 Mar 2026 16:18:13 +0000
Message-ID: <505103.c4163827345@nixpkgs.nixlore.dev>
In-Reply-To: <505103@nixpkgs.nixlore.dev>
References: <505103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505103#issuecomment-4163827345
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gepbird this is early work to get pnpm 11 working in nixpkgs.

Some pain points:

- We can't rely on `pnpm config` for most settings anymore as the options we were using are now workspace-specific apparently
- Fixing up the store takes a lot more work, as the index is now stored as a sqlite database. I wrote a script that uses `@pnpm/store.index` to modify the index to set `checkedAt` to 0
- Due to changes in `pnpmConfigHook` this causes a rebuild of all pnpm packages. As we don't know which pnpm version is used within the derivation, we have to modify the actual script.

I also added a package test specifically for pnpm 11 to have an end-to-end test in tree.
