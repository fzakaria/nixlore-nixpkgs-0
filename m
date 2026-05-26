From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] importNpmLock: workspace support
Date: Tue, 26 May 2026 14:32:52 +0000
Message-ID: <522939.rc3304508575@nixpkgs.nixlore.dev>
In-Reply-To: <522939.patch.71f5002f51ae@nixpkgs.nixlore.dev>
References: <522939@nixpkgs.nixlore.dev> <522939.patch.71f5002f51ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522939#discussion_r3304508575
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js b/pkgs/build-support/node/import-npm-lock/hooks/link-node-modules.js
> @@ -14,88 +14,127 @@ async function asyncFilter(arr, pred) {
> [...]
> +      const targetPath = path.join(targetDir, file);
> +      // Is this a scoped directory?
> +      if (file[0] === "@") {
> +        // If so, walk it because it might also contain symlinks to workspace source directories (see below)
> +        await relinkModulesDir(sourcePath, targetPath, storePrefix, path.join(workspaceLinkTargetPathPrefix, "../"));
> +      } else {
> +        // Is this a relative symlink, potentially pointing to a workspace source directory?
> +        if (await isSymlinkWithTargetPathPrefix(sourcePath, workspaceLinkTargetPathPrefix)) {

Note that this means we copy *any* relative symlink (i.e. those whose target begins with `../` etc.), no matter where they point (they may even end up pointing back into somewhere within `node_modules` itself). This could be made stricter by only copying those which actually point to a workspace source directory. Lemme know if you think that would be preferable (doing so will require reading `package.json`, obviously, which is why I decided to skimp on it for now).
