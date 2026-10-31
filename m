From: "Jeremy Fleischman" <me@jfly.fyi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/README: add instructions for what to do if vulnerability isn't patched
Date: Sat, 31 Oct 2026 15:23:33 +0000
Message-ID: <581435.patch.1bf000769f8f@nixpkgs.nixlore.dev>
In-Reply-To: <581435@nixpkgs.nixlore.dev>
References: <581435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581435/commits/1bf000769f8f40812a432b7ade8f478fe5123ea5
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got pinged by the security tracker in
<https://github.com/NixOS/nixpkgs/issues/581340>, and it linked me to
these instructions, which assumed that a patch exists for the
vulnerability.

If there isn't a patch, I assume that adding to
`meta.knownVulnerabilities` and considering removing the package are the
correct things to do?
---
 pkgs/README.md | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/pkgs/README.md b/pkgs/README.md
index ad72e8cdd16e..2c099ec7b517 100644
--- a/pkgs/README.md
+++ b/pkgs/README.md
@@ -1325,10 +1325,14 @@ Maintainers are encouraged to [subscribe to notifications](https://tracker.secur
 
 If you are investigating an [issue opened by the security tracker](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue%20state%3Aopen%20author%3Aapp%2Fnixpkgs-security-tracker):
 
-- Find the earliest patched version or a code patch in the CVE details;
-- Is the issue already patched (version up-to-date or patch applied manually) in Nixpkgs's `master` branch?
+- Has the vulnerability been patched? This information will be the earliest patched version or a code patch in the CVE details;
   - **No**:
-    - [Submit a security fix][security-fixes];
-    - Once the fix is merged into `master`, [submit the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests);
-  - **Yes**: [Backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
-- When the patch has made it into all the relevant branches (`master`, and the vulnerable releases), close the relevant issue(s).
+    - Submit a PR adding `meta.knownVulnerabilities` for the package, and [backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
+    - Consider [removing the package from nixpkgs](#deprecatingremoving-packages).
+  - **Yes**:
+    - Is the issue already patched (version up-to-date or patch applied manually) in Nixpkgs's `master` branch?
+      - **No**:
+        - [Submit a security fix][security-fixes];
+        - Once the fix is merged into `master`, [submit the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests);
+      - **Yes**: [Backport the change to the vulnerable release branch(es)](../CONTRIBUTING.md#how-to-backport-pull-requests).
+  - When the changes have made it into all the relevant branches (`master`, and the vulnerable releases), close the relevant issue(s).
