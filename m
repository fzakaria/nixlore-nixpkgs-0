From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stable-diffusion-cpp: Split outputs
Date: Thu, 29 Jan 2026 15:36:47 +0000
Message-ID: <485076.patch.a1726346519f@nixpkgs.nixlore.dev>
In-Reply-To: <485076@nixpkgs.nixlore.dev>
References: <485076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485076/commits/a1726346519ff8738f8498e765ce2968f9434c4d
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids conflict in output files with stable-diffusion-cpp. Ideally they
would probably both consume ggml instead of vendoring.
---
 pkgs/by-name/st/stable-diffusion-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 25fbed45c9d4..8de7da8c94fe 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -44,6 +44,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "stable-diffusion-cpp";
   version = "master-475-2efd199";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "leejet";
     repo = "stable-diffusion.cpp";
