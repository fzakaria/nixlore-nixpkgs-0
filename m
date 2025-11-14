From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsc-leetcode-cli: unbreak
Date: Fri, 14 Nov 2025 03:41:00 +0000
Message-ID: <461250.rc2525644860@nixpkgs.nixlore.dev>
In-Reply-To: <461250.rc2525616777@nixpkgs.nixlore.dev>
References: <461250@nixpkgs.nixlore.dev> <461250.rc2525616777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461250#discussion_r2525644860
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vs/vsc-leetcode-cli/package.nix b/pkgs/by-name/vs/vsc-leetcode-cli/package.nix
> @@ -19,6 +19,10 @@ buildNpmPackage {
>  
>    dontNpmBuild = true;
>  
> +  postInstall = ''
> +    find "$out/lib/node_modules" -xtype l -delete

>removed all symlinks

I intended to remove only the broken symlinks (`-xtype l`), not all of them (`-type l`).
My motivation is the same as https://github.com/NixOS/nixpkgs/pull/461091#discussion_r2525626026.

```
> find lib/node_modules -type l
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/detect-libc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/pkg
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/pkg-fetch
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/escodegen
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/esvalidate
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/sshpk-verify
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/rc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/eslint
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/which
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/acorn
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/nanoid
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/_mocha
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/jsesc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/json5
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/prebuild-install
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/esparse
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/uuid
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/parser
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/sshpk-sign
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/js-yaml
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/ncp
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/mocha
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/rimraf
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/mkdirp
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/esgenerate
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/semver
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/nyc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/sshpk-conv
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/flat
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/he
lib/node_modules/vsc-leetcode-cli/node_modules/utile/node_modules/.bin/mkdirp

> find lib/node_modules -xtype l
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/detect-libc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/pkg
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/pkg-fetch
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/rc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/eslint
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/which
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/nanoid
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/_mocha
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/jsesc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/json5
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/prebuild-install
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/parser
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/js-yaml
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/mocha
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/semver
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/nyc
lib/node_modules/vsc-leetcode-cli/node_modules/.bin/flat
```
