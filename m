From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] workflows/eval: upload maintainer list of all packages as artifact
Date: Thu, 30 Oct 2025 12:43:52 +0000
Message-ID: <456965.c3467807958@nixpkgs.nixlore.dev>
In-Reply-To: <456965@nixpkgs.nixlore.dev>
References: <456965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456965#issuecomment-3467807958
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The final artifact upload still fails with `Warning: No files were found with the provided path: combined/maintainers.json. No artifacts will be uploaded.`. I have no idea why. Everything else should work fine.

Ah, my bad: The `compare` job always run with the trusted CI code from the target branch, so the `combine` step will not respect the maintainers file, yet. This will work after merge.

The reason this is happening is that the `compare` step actually pulls out the maintainer data from nixpkgs right now. Once we replace this with this new maintainer map approach, we should be able to run combine and compare from the untrusted checkout (similar to how we do it for the main eval steps). This will give us a much more consistent Test workflow without these odd failures. Security-wise, this is fine: This code runs in the sandbox and even if it was to escape, the only privilege this workflow has is to write status checks to the checklist.
