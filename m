From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/backport: persist credentials
Date: Mon, 27 Oct 2025 08:01:56 +0000
Message-ID: <456114.patch.623b33839a5d@nixpkgs.nixlore.dev>
In-Reply-To: <456114@nixpkgs.nixlore.dev>
References: <456114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456114/commits/623b33839a5d5f43491ce25a20c30f92cc7549d9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added when introducing zizmor. It appears that the backport
action actually needs these credentials to persist, to be able to push
the branch.
---
 .github/workflows/backport.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/backport.yml b/.github/workflows/backport.yml
index 17a103c4ca7d..1826675c7501 100644
--- a/.github/workflows/backport.yml
+++ b/.github/workflows/backport.yml
@@ -40,7 +40,7 @@ jobs:
         with:
           ref: ${{ github.event.pull_request.head.sha }}
           token: ${{ steps.app-token.outputs.token }}
-          persist-credentials: false
+          persist-credentials: true
 
       - name: Log current API rate limits
         env:
