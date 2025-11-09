From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuseal: remove in-tree yarn.lock
Date: Sun, 09 Nov 2025 23:51:15 +0000
Message-ID: <459892.c3508960397@nixpkgs.nixlore.dev>
In-Reply-To: <459892@nixpkgs.nixlore.dev>
References: <459892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459892#issuecomment-3508960397
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i would very much like to get the `yarn.lock` removed. But sadly it does not build for me:
> 
> ```
> Running phase: unpackPhase
> unpacking source archive /nix/store/ksq3z37aljp1hvnw94l8kj2zsl1fj6xq-source
> source root is source
> Running phase: patchPhase
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> no configure script, doing nothing
> Executing yarnConfigHook
> Validating consistency between /build/source/yarn.lock and /nix/store/nmq58mclha8xwcif8qy6q0x8rpj67ynn-offline/yarn.lock
> yarn config v1.22.22
> success Set "yarn-offline-mirror" to "/nix/store/nmq58mclha8xwcif8qy6q0x8rpj67ynn-offline".
> Done in 0.26s.
> yarn install v1.22.22
> [1/4] Resolving packages...
> error Couldn't find the binary git
> info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
> ```
> 
> by adding `git` via `docusealWeb.nativeBuildInputs`:
> 
> ```
> Running phase: unpackPhase
> unpacking source archive /nix/store/ksq3z37aljp1hvnw94l8kj2zsl1fj6xq-source
> source root is source
> Running phase: patchPhase
> Running phase: updateAutotoolsGnuConfigScriptsPhase
> Running phase: configurePhase
> no configure script, doing nothing
> Executing yarnConfigHook
> Validating consistency between /build/source/yarn.lock and /nix/store/nmq58mclha8xwcif8qy6q0x8rpj67ynn-offline/yarn.lock
> yarn config v1.22.22
> success Set "yarn-offline-mirror" to "/nix/store/nmq58mclha8xwcif8qy6q0x8rpj67ynn-offline".
> Done in 0.57s.
> yarn install v1.22.22
> [1/4] Resolving packages...
> error Command failed.
> Exit code: 128
> Command: git
> Arguments: ls-remote --tags --heads https://github.com/docusealco/turbo
> Directory: /build/source
> Output:
> fatal: unable to access 'https://github.com/docusealco/turbo/': Could not resolve host: github.com
> info Visit https://yarnpkg.com/en/docs/cli/install for documentation about this command.
> ```

What is the goal of the patch? To remove the github dependency? Or for some other reason? Currently it just deletes a single part of the yarn.lock, and I'm not sure how that makes it build any differently from normally, considering that the resolution is not changed.
