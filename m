From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] llama-cpp: Split outputs
Date: Thu, 29 Jan 2026 15:36:46 +0000
Message-ID: <485076.patch.2e3a1cb6b04e@nixpkgs.nixlore.dev>
In-Reply-To: <485076@nixpkgs.nixlore.dev>
References: <485076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485076/commits/2e3a1cb6b04e4f3024a98274e4aa3b4ea7bfe758
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids conflict in output files with stable-diffusion-cpp. Ideally they
would probably both consume ggml instead of vendoring.
---
 pkgs/by-name/ll/llama-cpp/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index 93235e8127f9..03984a959d60 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -76,6 +76,11 @@ effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "llama-cpp";
   version = "7772";
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   src = fetchFromGitHub {
     owner = "ggml-org";
     repo = "llama.cpp";
