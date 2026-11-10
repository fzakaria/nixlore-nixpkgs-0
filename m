From: "Luke Curley" <kixelated@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] playwright-driver: fail update.sh when DRIVER_VERSION cannot be fetched
Date: Tue, 10 Nov 2026 00:07:03 +0000
Message-ID: <585789.patch.7820e0e93a55@nixpkgs.nixlore.dev>
In-Reply-To: <585789@nixpkgs.nixlore.dev>
References: <585789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789/commits/7820e0e93a554d66bea14eaa46aa6966c0ae0656
X-GitHub-Login: kixelated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/development/web/playwright/update.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/web/playwright/update.sh b/pkgs/development/web/playwright/update.sh
index 6a90ca35704a..845fe34a64c2 100755
--- a/pkgs/development/web/playwright/update.sh
+++ b/pkgs/development/web/playwright/update.sh
@@ -32,10 +32,14 @@ python_version=$(github_api_get https://api.github.com/repos/microsoft/playwrigh
 # Playwright version, but upstream occasionally ships additional npm-only patch
 # releases. Resolve the latest patch in the same major.minor series.
 driver_version_url="https://github.com/microsoft/playwright-python/raw/v${python_version}/DRIVER_VERSION"
-python_driver_version=$(curl -fsSL "$driver_version_url" | grep -Eo '[0-9]+\.[0-9]+\.[0-9]+' || true)
+driver_version_file=$(curl -fsSL "$driver_version_url")
 # Upstream sometimes pins DRIVER_VERSION to a playwright commit SHA instead of
 # a version; fall back to the python release's version in that case.
-python_driver_version=${python_driver_version:-$python_version}
+if [[ $driver_version_file =~ [0-9]+\.[0-9]+\.[0-9]+ ]]; then
+    python_driver_version=${BASH_REMATCH[0]}
+else
+    python_driver_version=$python_version
+fi
 python_major_minor=$(major_minor "$python_driver_version")
 resolve_driver_version_latest_patch() {
     local mm_escaped
