From: "Hans Joachim Kliemeck" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: CVE-2026-27459
Date: Tue, 24 Mar 2026 09:57:15 +0000
Message-ID: <502987.patch.25b47d8e2518@nixpkgs.nixlore.dev>
In-Reply-To: <502987@nixpkgs.nixlore.dev>
References: <502987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502987/commits/25b47d8e2518f6b54fb5c216de7a2ed7b45d7373
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/package.nix | 18 +-----------------
 1 file changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
index 4700d958d68d..a8965185fa6a 100644
--- a/pkgs/by-name/go/google-cloud-sdk/package.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/package.nix
@@ -26,24 +26,8 @@
 
 let
   python3 = python312;
-  # include a compatible pyopenssl version: https://github.com/NixOS/nixpkgs/issues/379291
-  # remove ASAP: https://github.com/googleapis/google-api-python-client/issues/2554
-  pythonCustom = python3.override {
-    self = pythonCustom;
-    packageOverrides = _: super: {
-      pyopenssl = super.pyopenssl.overridePythonAttrs (old: rec {
-        version = "24.2.1";
-        src = old.src.override {
-          tag = version;
-          hash = "sha256-/TQnDWdycN4hQ7ZGvBhMJEZVafmL+0wy9eJ8hC6rfio=";
-        };
-        # 36 failed tests
-        doCheck = false;
-      });
-    };
-  };
 
-  pythonEnv = pythonCustom.withPackages (
+  pythonEnv = python3.withPackages (
     p:
     with p;
     [
