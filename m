From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] importNpmLock: fix handling of git url
Date: Thu, 30 Oct 2025 20:39:53 +0000
Message-ID: <456663.c3470052522@nixpkgs.nixlore.dev>
In-Reply-To: <456663@nixpkgs.nixlore.dev>
References: <456663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456663#issuecomment-3470052522
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed a few other issues:

1. Using a directory for a package's source causes npm to skip fetching transitive dependencies, presumably because it expects the user to have installed deps directly. I worked around that by packing it into a tgz using runCommand which bypasses the issue.

2. `buildNpmPackage` with `importNpmLock` fails when running `npm purge` in the install phase. Since package(-lock).json has already been replaced back, it attemps to download one of the dependencies and fails because it's not in the cache.  I changed that logic to replace it within $out instead.

3. If a package's direct dependency is also mentioned in `overrides`, installing the patched package.json file will fail with EOVERRIDE because the value in overrides differs from the one in the dependencies (see the overrides test). Since this section is only used for generating the lock file, removing it from the patched package.json file works correctly.
