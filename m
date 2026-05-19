From: "SamirTalwar" <SamirTalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] import-npm-lock: fixes to correctly package Git dependencies
Date: Tue, 19 May 2026 21:52:54 +0000
Message-ID: <522083.rc3269873180@nixpkgs.nixlore.dev>
In-Reply-To: <522083.patch.3cf242adde7a@nixpkgs.nixlore.dev>
References: <522083@nixpkgs.nixlore.dev> <522083.patch.3cf242adde7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522083#discussion_r3269873180
X-GitHub-Login: SamirTalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js b/pkgs/build-support/node/import-npm-lock/hooks/canonicalize-symlinks.js
> @@ -6,38 +6,42 @@ const path = require("path");
> [...]
>    await Promise.all(
>      symlinks.map(async (stat) => {
>        const target = await fs.promises.realpath(stat.path);
> -      if (target.startsWith(storePrefix)) {
> +      // We assume that symlinks within the root can remain without issue.
> +      if (!target.startsWith(root + "/")) {
>          await fs.promises.unlink(stat.path);
> -        await fs.promises.symlink(target, stat.path);

I couldn't make this work for my use case, even when restricting it to symlinks within the store. It ends up canonicalizing the symlinks with the build directory as the target, which seems quite unhelpful.

If I am missing something, please let me know.
