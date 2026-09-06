From: "VykosMolt" <illjaesterhazy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tuned: accept extra keys in ppdSettings.main
Date: Sun, 06 Sep 2026 19:52:17 +0000
Message-ID: <560659.patch.b6a4ae9d063d@nixpkgs.nixlore.dev>
In-Reply-To: <560659@nixpkgs.nixlore.dev>
References: <560659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560659/commits/b6a4ae9d063daf982757e35680f4d9577b2daba7
X-GitHub-Login: VykosMolt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main section is a plain submodule without a freeform type, so
upstream keys such as sysfs_acpi_monitor were rejected.

Fixes #521416

Assisted-by: Claude Code (Claude Fable 5.1)
Co-Authored-By: Claude Fable 5.1 <noreply@anthropic.com>
Claude-Session: https://claude.ai/code/session_017BRSfkVqsVtFHCs43Yo2KF
---
 nixos/modules/services/hardware/tuned.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/hardware/tuned.nix b/nixos/modules/services/hardware/tuned.nix
index f399dc55c306..c373c707deed 100644
--- a/nixos/modules/services/hardware/tuned.nix
+++ b/nixos/modules/services/hardware/tuned.nix
@@ -20,6 +20,8 @@ let
     options = {
       main = lib.mkOption {
         type = lib.types.submodule {
+          freeformType = lib.types.attrsOf ppdSettingsFormat.lib.types.atom;
+
           options = {
             default = lib.mkOption {
               type = lib.types.str;
