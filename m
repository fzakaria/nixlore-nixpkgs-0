From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actions/checkout: retry transient API failures
Date: Fri, 10 Jul 2026 08:54:21 +0000
Message-ID: <540255.patch.ea1628f4e77d@nixpkgs.nixlore.dev>
In-Reply-To: <540255@nixpkgs.nixlore.dev>
References: <540255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540255/commits/ea1628f4e77d2b4431cc79f79e98a665e56db63b
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Retry transient GitHub API failures when resolving ci/pinned.json so unrelated PR jobs can continue.

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 .github/actions/checkout/action.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
index 5b8d2f2d8c65..83995b1cb31c 100644
--- a/.github/actions/checkout/action.yml
+++ b/.github/actions/checkout/action.yml
@@ -19,6 +19,7 @@ runs:
         TARGET_SHA: ${{ inputs.target-as-trusted-at }}
         PIN_BUMP_SHA: ${{ inputs.untrusted-pin-bump }}
       with:
+        retries: 3
         script: |
           const { rm, writeFile } = require('node:fs/promises')
           const { spawn } = require('node:child_process')
