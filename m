From: "baptiste0928" <baptiste0928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.4.2 -> 1.4.4
Date: Fri, 23 Oct 2026 10:53:38 +0000
Message-ID: <577354.c6363252669@nixpkgs.nixlore.dev>
In-Reply-To: <577354@nixpkgs.nixlore.dev>
References: <577354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577354#issuecomment-6363252669
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Investigated about these hash mismatches, this is caused by bun 1.4.4 using different folder names in `node_modules/.bun`. It's not breaking since these folders are resolved with symlinks, so this new bun update can run with a `node_modules` from the previous version.

The issue is that this changes the pinned hash of the `node_modules` of every package using bun. These failures are currently hidden by the binary cache since the FOD output path doesn't depend on the bun version, but it shows as soon as something builds from source (e.g. that explains the `cline` failure, its `node_modules` exceed cache limits and isn't cached).

I'm not sure what's the best option here. From what I see:
- Ideally we should update the hash for each package. I'm not sure what's the usual process to do that and if we can automate it (with like `nixpkgs-update`?). Tried to do it locally on my computer but it OOMed in the middle of the process.
- Merge as-is and rely on the binary cache to hide the issue until all the packages are fixed. Unblocks this PR that contains security fixes faster, but we'll have a bunch of technically broken packages.
