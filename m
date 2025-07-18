From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mir_2_15: Apply patch to fix compat with newer GTest
Date: Fri, 18 Jul 2025 22:17:59 +0000
Message-ID: <426506.patch.17016c0ca0d7@nixpkgs.nixlore.dev>
In-Reply-To: <426506@nixpkgs.nixlore.dev>
References: <426506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426506/commits/17016c0ca0d7d82636d200b0e967f08f61a5f76c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 36064f9aa178..70da32a40b53 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -79,6 +79,18 @@ in
         ];
         hash = "sha256-jVhVR7wZZZGRS40z+HPNoGBLHulvE1nHRKgYhQ6/g9M=";
       })
+
+      # Fix compat with newer GTest
+      # Remove when version > 2.21.1
+      (fetchpatch {
+        name = "0201-Fix-gtest-nodiscard-error.patch";
+        url = "https://github.com/canonical/mir/commit/60dab2b197deb159087e44865e7314ad2865b79d.patch";
+        includes = [
+          "tests/integration-tests/input/test_single_seat_setup.cpp"
+          "tests/unit-tests/input/test_default_input_device_hub.cpp"
+        ];
+        hash = "sha256-gzLVQW9Z6y+s2D7pKtp0ondQrjkzZ5iUYhGDPqFXD5M=";
+      })
     ];
   };
 }
