From: "avlnoir" <avlnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] s2n-tls: enable strictDeps, enable structuredAttrs
Date: Fri, 02 Oct 2026 03:04:45 +0000
Message-ID: <568987.r5387936884@nixpkgs.nixlore.dev>
In-Reply-To: <568987@nixpkgs.nixlore.dev>
References: <568987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568987#pullrequestreview-5387936884
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Additional local testing:

- `aws-c-io` and `aws-crt-cpp` build successfully.
- `pkgsCross.aarch64-multiplatform.s2n-tls` builds successfully.
- An external CMake consumer using `find_package(s2n REQUIRED)` and `AWS::s2n` builds and runs successfully on both the base and this PR.
- Compared the base and PR `out`/`dev` outputs. The only differences are embedded `s2n-tls` store paths in generated CMake metadata and `propagated-build-inputs`; after normalizing store hashes, the contents are identical.

Looks good to me：）

Reviewed-by: avlnoir <avlnoir@users.noreply.github.com>
