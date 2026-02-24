From: "Mario" <191101255+wariuccio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mqtt-exporter: fix build using newer prometheus-client
Date: Tue, 24 Feb 2026 17:16:18 +0000
Message-ID: <493716.patch.46b4bc492787@nixpkgs.nixlore.dev>
In-Reply-To: <493716@nixpkgs.nixlore.dev>
References: <493716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493716/commits/46b4bc492787bf080df7f5ef99f6d5b217b50e02
X-GitHub-Login: wariuccio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mq/mqtt-exporter/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/mq/mqtt-exporter/package.nix b/pkgs/by-name/mq/mqtt-exporter/package.nix
index 4be3d0506628..522d8c615074 100644
--- a/pkgs/by-name/mq/mqtt-exporter/package.nix
+++ b/pkgs/by-name/mq/mqtt-exporter/package.nix
@@ -23,6 +23,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       url = "https://github.com/kpetremann/mqtt-exporter/commit/53f5f31b28cb5aeec1c8d0bb7d1aea56f036082e.diff";
       hash = "sha256-LS+kO6bHofNQxk9o+ExsJnaecwfY/40S0MIJwpJxCAI=";
     })
+    (fetchpatch {
+      name = "updated prometheus-client from 0.22.1 to 0.24.1";
+      url = "https://patch-diff.githubusercontent.com/raw/kpetremann/mqtt-exporter/pull/130.diff";
+      hash = "sha256-9xdZ4HCVfi64HawcyfI/nlg0l5Npl+qbAaW8l/VhFO0=";
+    })
   ];
 
   build-system = with python3.pkgs; [ setuptools ];
