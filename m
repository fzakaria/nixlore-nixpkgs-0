From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] doc: apply styleguide to the JavaScript languages-frameworks section
Date: Tue, 21 Jul 2026 09:01:10 +0000
Message-ID: <543682.rc3620789115@nixpkgs.nixlore.dev>
In-Reply-To: <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
References: <543682@nixpkgs.nixlore.dev> <543682.patch.4cdded4d02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543682#discussion_r3620789115
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -2,65 +2,91 @@
>  
>  ## Introduction {#javascript-introduction}
>  
> -This contains instructions on how to package JavaScript applications.
> +Package a Node.js application in Nixpkgs by matching the tool to the lock file that upstream ships. Use `buildNpmPackage` for `package-lock.json`, the pnpm hooks for `pnpm-lock.yaml`, and the Yarn helpers for `yarn.lock`.

There are two use cases:

- packaging upstream repos for the use in nixpkgs
- downstream packaging in tree


I'd like to break the last sentence apart.
The lockfile indicates the used package manager. 
So packaging requires the matching Toolchain. 
I.e. package-lock.json = npm => buildNpmPackage
