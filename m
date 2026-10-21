From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] php: fix `filter` tests
Date: Wed, 21 Oct 2026 14:29:03 +0000
Message-ID: <576865.patch.7bbcbc9d8cdf@nixpkgs.nixlore.dev>
In-Reply-To: <576865@nixpkgs.nixlore.dev>
References: <576865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576865/commits/7bbcbc9d8cdf74d257354bc3e9511588f2178081
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `php` that ends up used for the test is the unwrapped one without
any extensions. Add `-d` to work around this problem.

Co-authored-by: eyjhb <eyjhbb@gmail.com>
(cherry picked from commit a5fc1be5b6c2d0c934143b57363aef9a15cce508)
---
 pkgs/top-level/php-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 4862bee32275..2cfef0206938 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -473,6 +473,13 @@ lib.makeScope pkgs.newScope (
             {
               name = "filter";
               buildInputs = [ pcre2 ];
+              postConfigure = ''
+                substituteInPlace \
+                  tests/oom_filter_input.phpt \
+                  tests/oom_filter_input_array.phpt \
+                  tests/oom_filter_default_encoded.phpt \
+                  --replace-fail "'-n'," "'-n', '-d', 'extension=$PWD/modules/filter.so',"
+              '';
             }
             {
               name = "ftp";
