From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rosbags: init as 0.10.11 (as application)
Date: Fri, 26 Sep 2025 11:53:09 +0000
Message-ID: <446327.patch.52e89fa1f820@nixpkgs.nixlore.dev>
In-Reply-To: <446327@nixpkgs.nixlore.dev>
References: <446327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446327/commits/52e89fa1f8208e8683ee0a9317eaeda07af02a7c
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rosbags/package.nix | 5 +++++
 1 file changed, 5 insertions(+)
 create mode 100644 pkgs/by-name/ro/rosbags/package.nix

diff --git a/pkgs/by-name/ro/rosbags/package.nix b/pkgs/by-name/ro/rosbags/package.nix
new file mode 100644
index 000000000000..ef38af7f3828
--- /dev/null
+++ b/pkgs/by-name/ro/rosbags/package.nix
@@ -0,0 +1,5 @@
+{ python3Packages }:
+
+(python3Packages.toPythonApplication python3Packages.rosbags).overrideAttrs (_: {
+  meta.mainProgram = "rosbags-convert";
+})
