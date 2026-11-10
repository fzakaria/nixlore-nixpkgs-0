From: "Luke Curley" <432854+kixelated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] playwright-driver: tolerate a commit SHA in DRIVER_VERSION in update.sh
Date: Tue, 10 Nov 2026 00:06:59 +0000
Message-ID: <585789.patch.92043e42f55e@nixpkgs.nixlore.dev>
In-Reply-To: <585789@nixpkgs.nixlore.dev>
References: <585789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789/commits/92043e42f55ea91b0113c02fda29b134cf4bf5f3
X-GitHub-Login: kixelated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

playwright-python v1.65.0 pins DRIVER_VERSION to the playwright v1.65.0
tag's commit SHA instead of a version string.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/development/web/playwright/update.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
index dbe8b6a60582..6a90ca35704a 100755
--- a/pkgs/development/web/playwright/update.sh
+++ b/pkgs/development/web/playwright/update.sh
@@ -32,7 +32,10 @@ python_version=$(github_api_get https://api.github.com/repos/microsoft/playwrigh
 # Playwright version, but upstream occasionally ships additional npm-only patch
 # releases. Resolve the latest patch in the same major.minor series.
 driver_version_url="https://github.com/microsoft/playwright-python/raw/v${python_version}/DRIVER_VERSION"
-python_driver_version=$(curl -fsSL "$driver_version_url" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+')
+python_driver_version=$(curl -fsSL "$driver_version_url" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+' || true)
+# Upstream sometimes pins DRIVER_VERSION to a playwright commit SHA instead of
+# a version; fall back to the python release's version in that case.
+python_driver_version=${python_driver_version:-$python_version}
 python_major_minor=$(major_minor "$python_driver_version")
 resolve_driver_version_latest_patch() {
     local mm_escaped
