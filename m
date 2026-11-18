From: "Patrick Chilton" <chpatrick@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix: fix checkout regression from the CVE-2026-101266 patch
Date: Wed, 18 Nov 2026 19:46:02 +0000
Message-ID: <590047.patch.e452d5378554@nixpkgs.nixlore.dev>
In-Reply-To: <590047@nixpkgs.nixlore.dev>
References: <590047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590047/commits/e452d5378554ca18944e376db2abb05d26cb58fc
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The CVE-2026-101266 fix made checkout validate every step before the
selected one, so customers who completed a step could be sent back with
"please enter your name" or an empty cart. Upstream released this hotfix
together with the security fix in 2026.5.6, 2026.6.3, 2026.7.2 and
2026.8.0, but only the security commit was backported here.

https://github.com/pretix/pretix/commit/d339e1d594db4511233cb238f15eee902d664454

Assisted-By: Claude Opus 5.5
---
 pkgs/by-name/pr/pretix/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/pr/pretix/package.nix b/pkgs/by-name/pr/pretix/package.nix
index 2e38f1c47957..a5f8e91fc58a 100644
--- a/pkgs/by-name/pr/pretix/package.nix
+++ b/pkgs/by-name/pr/pretix/package.nix
@@ -94,6 +94,14 @@ python.pkgs.buildPythonApplication rec {
       url = "https://github.com/pretix/pretix/commit/a86f6f295d1e02f8f228f00e0892b5c8d56c481e.patch";
       hash = "sha256-bbQ/+Xq43nDABEuRy0RQojCS96l3+qjNdVeoD3c9+wc=";
     })
+    # Follow-up to the CVE-2026-101266 fix, which made checkout validate every step before the
+    # selected one, so completing a step could bounce back with "please enter your name" or an
+    # empty cart. Upstream shipped it with that fix in 2026.5.6, 2026.6.3, 2026.7.2 and 2026.8.0.
+    (fetchpatch {
+      name = "CVE-2026-101266-hotfix.patch";
+      url = "https://github.com/pretix/pretix/commit/d339e1d594db4511233cb238f15eee902d664454.patch";
+      hash = "sha256-YorWv3P62Iot/wR1SuK7KCNk0KFSjUW7ZQlWCb/n7gw=";
+    })
     (fetchpatch {
       name = "CVE-2026-101267.patch";
       url = "https://github.com/pretix/pretix/commit/afe87dcda1a25a8bded9e21dc55e817d6f23ad24.patch";
