From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] workflows/bot: request read permissions for members
Date: Sat, 01 Nov 2025 15:02:07 +0000
Message-ID: <457557.patch.78b53d031c5a@nixpkgs.nixlore.dev>
In-Reply-To: <457557@nixpkgs.nixlore.dev>
References: <457557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457557/commits/78b53d031c5a912ac0adabf53aa341858d1e3718
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs-ci token used in CI doesn't have permissions to read the
member list of the nixpkgs-committers team, yet. Let's request this
permission and see whether that fixes the errors we get so far.

(cherry picked from commit a5296ec9d5d24f19511ca96a13461cff5a6ff212)
---
 .github/workflows/bot.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/bot.yml b/.github/workflows/bot.yml
index cb1df7bdb0a1..8e37cf2aabc9 100644
--- a/.github/workflows/bot.yml
+++ b/.github/workflows/bot.yml
@@ -60,8 +60,10 @@ jobs:
         with:
           app-id: ${{ vars.NIXPKGS_CI_APP_ID }}
           private-key: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
+          permission-administration: read
           permission-contents: write
           permission-issues: write
+          permission-members: read
           permission-pull-requests: write
 
       - name: Log current API rate limits
