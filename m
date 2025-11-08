From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] switch-to-configuration-ng: fix error message for preSwitchCheck arg
Date: Sat, 08 Nov 2025 15:21:42 +0000
Message-ID: <459782.patch.1fa0a68c01c8@nixpkgs.nixlore.dev>
In-Reply-To: <459782@nixpkgs.nixlore.dev>
References: <459782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459782/commits/1fa0a68c01c80a7e3d7680a8a9449ebad848c663
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8497842c3f2fa12d3482ad22723aff7eec1db003)
---
 pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
index 8baf5924a7db..785d46afc055 100644
--- a/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
+++ b/pkgs/by-name/sw/switch-to-configuration-ng/src/src/main.rs
@@ -142,7 +142,7 @@ fn parse_os_release() -> Result<HashMap<String, String>> {
 fn do_pre_switch_check(command: &str, toplevel: &Path, action: &Action) -> Result<()> {
     let mut cmd_split = command.split_whitespace();
     let Some(argv0) = cmd_split.next() else {
-        bail!("missing first argument in install bootloader commands");
+        bail!("missing first argument in pre-switch check");
     };
 
     match std::process::Command::new(argv0)
