From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/45] fetchDenoDeps: automatic e2e test invalidation on source change
Date: Mon, 20 Oct 2025 16:53:18 +0000
Message-ID: <453904.patch.501a6ba92ac4@nixpkgs.nixlore.dev>
In-Reply-To: <453904@nixpkgs.nixlore.dev>
References: <453904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453904/commits/501a6ba92ac4474aad6cd8c42d964ac853682be2
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fetchDenoDeps-e2e-tests/default.nix              | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
index 920c6bd39119..c98fff3aa90a 100644
--- a/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
+++ b/pkgs/test/build-deno-package/fetchDenoDeps-e2e-tests/default.nix
@@ -1,18 +1,22 @@
-{ fetchDenoDeps }:
+{ fetchDenoDeps, fetch-deno-deps-scripts }:
+let
+  # to invalidate tests when source changed
+  fetcherSrc = "${fetch-deno-deps-scripts.deno}";
+in
 {
   fetchDenoDeps-e2e-tests = {
     just-jsr-linux = fetchDenoDeps {
-      name = "test-deno-fetch";
+      name = "test-deno-fetch-${fetcherSrc}";
       denoLock = ./just-jsr/deno.lock;
       hash = "sha256-e3PiKCDZo6b+4BsS087cvKwxpSDu2RD5fkhxOLt89uE=";
     };
     with-https-linux = fetchDenoDeps {
-      name = "test-deno-fetch";
+      name = "test-deno-fetch-${fetcherSrc}";
       denoLock = ./with-https/deno.lock;
       hash = "sha256-vhM+WIH28FA+W3wW496UZ+vxWkOK7c9Xlk9t8fMAXco=";
     };
     with-https-and-npm-linux = fetchDenoDeps {
-      name = "test-deno-fetch";
+      name = "test-deno-fetch-${fetcherSrc}";
       denoLock = ./with-https-and-npm/deno.lock;
       hash = "sha256-AeGnHTQHIiK8DbITmUPMqRpfyrEplSYfgrgvXQqRCXg=";
     };
