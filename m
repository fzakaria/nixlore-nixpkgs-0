From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chromium: enable structuredAttrs for crubit
Date: Wed, 04 Nov 2026 08:49:49 +0000
Message-ID: <583105.patch.e9073fa679b4@nixpkgs.nixlore.dev>
In-Reply-To: <583105@nixpkgs.nixlore.dev>
References: <583105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583105/commits/e9073fa679b4924c22631310dd630a54d7c8e555
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 0d5ffe19b140..23dab07f4315 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -229,6 +229,8 @@ let
 
     inherit (_crubit) version cargoHash;
 
+    __structuredAttrs = true;
+
     src = fetchFromGitiles {
       url = "https://chromium.googlesource.com/external/github.com/google/crubit.git";
       # https://chromium.googlesource.com/chromium/src/+/154.0.8037.57/tools/rust/update_rust.py#48
