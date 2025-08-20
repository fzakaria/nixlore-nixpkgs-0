From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] workflows/pr.prepare: specify cone mode explicitly
Date: Wed, 20 Aug 2025 15:23:59 +0000
Message-ID: <435302.patch.f35d1cd2cc4e@nixpkgs.nixlore.dev>
In-Reply-To: <435302@nixpkgs.nixlore.dev>
References: <435302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435302/commits/f35d1cd2cc4e703530a003e2e6d4ea08d40cab8e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the default, but who's supposed to know about that? Let's make
it explicit to be clear about the availability of files in `ci/`.
---
 .github/workflows/pr.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/pr.yml b/.github/workflows/pr.yml
index a09c51eeae7e..80deea95624c 100644
--- a/.github/workflows/pr.yml
+++ b/.github/workflows/pr.yml
@@ -32,6 +32,7 @@ jobs:
     steps:
       - uses: actions/checkout@08c6903cd8c0fde910a37f88322edcfb5dd907a8 # v5.0.0
         with:
+          sparse-checkout-cone-mode: true # default, for clarity
           sparse-checkout: |
             ci/github-script
       - id: prepare
