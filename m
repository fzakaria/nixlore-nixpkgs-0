From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langchain-core: fix passthru.tests
Date: Tue, 10 Mar 2026 13:08:11 +0000
Message-ID: <498532.patch.82355be465b3@nixpkgs.nixlore.dev>
In-Reply-To: <498532@nixpkgs.nixlore.dev>
References: <498532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498532/commits/82355be465b38212c75493ba0888d4a52d1f097e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-core/default.nix         | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index d8d724d84404..581186b0d709 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -120,6 +120,17 @@ buildPythonPackage (finalAttrs: {
     # AssertionError: assert [+ received] == [- snapshot]
     "test_graph_sequence_map"
     "test_representation_of_runnables"
+
+    # Requires network access
+    "test_discord_webhook"
+    "test_https_only_mode"
+    "test_ngrok_url"
+    "test_safe_url_returns_true"
+    "test_slack_webhook"
+    "test_valid_public_https_url"
+    "test_valid_public_http_url"
+    "test_valid_url_accepted"
+    "test_webhook_site"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Langchain-core the following tests due to the test comparing execution time with magic values.
