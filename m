From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esphome: unquote makeWrapperArgs values
Date: Mon, 26 Oct 2026 19:34:18 +0000
Message-ID: <579359.patch.da1ab33aa94e@nixpkgs.nixlore.dev>
In-Reply-To: <579359@nixpkgs.nixlore.dev>
References: <579359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579359/commits/da1ab33aa94e3ff4aca1ccae2d54bb19a4accb19
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since d5fa13f7d404 ("esphome: fix makeWrapperArgs") split the wrapper args
into separate list elements, they are passed to makeWrapper as-is under
__structuredAttrs instead of being word-split and unquoted by the shell.
The shell quotes therefore ended up in the values, and the wrapper exported
PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION="'python'", which protobuf rejects:

  ValueError: PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION 'python' is not
  supported. Please set to 'python', 'cpp' or 'upb'.
---
 pkgs/by-name/es/esphome/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
index 8610ef00792e..e25e132a1935 100644
--- a/pkgs/by-name/es/esphome/package.nix
+++ b/pkgs/by-name/es/esphome/package.nix
@@ -129,12 +129,12 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
     "--set"
     "ESPHOME_USE_SUBPROCESS"
-    "''"
+    ""
 
     # https://github.com/NixOS/nixpkgs/issues/362193
     "--set"
     "PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION"
-    "'python'"
+    "python"
   ];
 
   # Needed for tests
