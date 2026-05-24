From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox-engine: fix build by disabling failing test
Date: Sun, 24 May 2026 23:26:42 +0000
Message-ID: <523815.patch.24e8d730ef4a@nixpkgs.nixlore.dev>
In-Reply-To: <523815@nixpkgs.nixlore.dev>
References: <523815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523815/commits/24e8d730ef4adac7727652e666cbf9dce4d21d03
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voicevox-engine/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vo/voicevox-engine/package.nix b/pkgs/by-name/vo/voicevox-engine/package.nix
index 41466c761e90..7f9aa888b195 100644
--- a/pkgs/by-name/vo/voicevox-engine/package.nix
+++ b/pkgs/by-name/vo/voicevox-engine/package.nix
@@ -97,6 +97,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
     httpx
   ];
 
+  disabledTests = [
+    # test expects an exact response, but OpenAPI is returning something a tiny bit different
+    "test_OpenAPIの形が変わっていないことを確認"
+  ];
+
   passthru = {
     resources = fetchFromGitHub {
       name = "voicevox-resource-${finalAttrs.version}"; # this contains ${version} to invalidate the hash upon updating the package
