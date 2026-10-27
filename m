From: "Raul E Rangel" <raul@bestmail.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stirling-pdf: let LibreOffice run under the service hardening
Date: Tue, 27 Oct 2026 04:07:03 +0000
Message-ID: <579508.patch.df87737d371f@nixpkgs.nixlore.dev>
In-Reply-To: <579508@nixpkgs.nixlore.dev>
References: <579508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579508/commits/df87737d371f99f8b1a4e6b08c6461bbd0e855b9
X-GitHub-Login: ismell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Office-to-PDF conversion (/api/v1/convert/file/pdf) runs soffice inside
the service, and two hardening settings each stop it:

- LibreOffice's launcher exits with "/proc not mounted" unless it can
  stat /proc/version, which ProcSubset = "pid" hides. Use "all";
  ProtectProc = "invisible" still hides other users' processes.

- soffice.bin calls chown() while saving its profile and ignores a
  failure, but @chown is denied and systemd's default action kills the
  process with SIGSYS. Return EPERM for @chown only; every other denied
  syscall still kills the process.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/web-apps/stirling-pdf.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
index aa85f6bed77d..243e8257ad5f 100644
--- a/nixos/modules/services/web-apps/stirling-pdf.nix
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -103,7 +103,8 @@ in
         PrivateDevices = true;
         PrivateTmp = true;
         PrivateUsers = true;
-        ProcSubset = "pid";
+        # LibreOffice's launcher exits unless it can stat /proc/version.
+        ProcSubset = "all";
         ProtectClock = true;
         ProtectControlGroups = true;
         ProtectHome = true;
@@ -121,7 +122,11 @@ in
         RestrictRealtime = true;
         SystemCallArchitectures = "native";
         SystemCallFilter = [
-          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @clock @setuid @chown"
+          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @clock @setuid"
+          # LibreOffice calls chown() when saving its profile and carries on if
+          # it fails. Return EPERM instead of killing it; this must come after
+          # @privileged, which also contains @chown.
+          "~@chown:EPERM"
         ];
         UMask = "0077";
       };
