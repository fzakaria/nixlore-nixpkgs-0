From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] workflows/teams: restrict to NixOS org
Date: Mon, 10 Nov 2025 20:00:24 +0000
Message-ID: <460458.patch.694cb8ac102f@nixpkgs.nixlore.dev>
In-Reply-To: <460458@nixpkgs.nixlore.dev>
References: <460458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460458/commits/694cb8ac102f3bc3a427fe3cf716a844648b5bad
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without the restriction the workflow would trigger on all forks,
but it is only relevant on NixOS/nixpkgs
---
 .github/workflows/teams.yml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/.github/workflows/teams.yml b/.github/workflows/teams.yml
index b848983b5aa2..cca0ca1f65da 100644
--- a/.github/workflows/teams.yml
+++ b/.github/workflows/teams.yml
@@ -14,6 +14,7 @@ defaults:
 
 jobs:
   sync:
+    if: github.event_name != 'schedule' || github.repository_owner == 'NixOS'
     runs-on: ubuntu-24.04-arm
     steps:
       # Use a GitHub App to create the PR so that CI gets triggered and to
