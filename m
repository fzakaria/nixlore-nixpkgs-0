From: "Yusuf Bham" <git@fiftysix.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd: enable startSession for run0
Date: Sun, 16 Aug 2026 21:22:11 +0000
Message-ID: <553446.patch.0ac20b8d029f@nixpkgs.nixlore.dev>
In-Reply-To: <553446@nixpkgs.nixlore.dev>
References: <553446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553446/commits/0ac20b8d029f5c33f8a0dbc0e121a996233b38ab
X-GitHub-Login: fifty-six
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This matches upstream's behavior of using pam_systemd.so.
Without this, `run0 --empower` doesn't get an
`XDG_RUNTIME_DIR`, which hampers the use of anything
requiring such, like systemctl or nested run0.

We can enable this without issues now because of 5c636d929789e.
Since run0 uses `user-early-light`, which is a user session
type without using the user service manager, we would
previously have switch-to-configuration-ng fail if run via
run0 with startSession started. With this alleviated though,
I haven't found any issues.
---
 nixos/modules/system/boot/systemd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
index 10dd33eac8c2..99d605daaf31 100644
--- a/nixos/modules/system/boot/systemd.nix
+++ b/nixos/modules/system/boot/systemd.nix
@@ -913,6 +913,7 @@ in
         # Upstream config: https://github.com/systemd/systemd/blob/main/src/run/systemd-run0.in
         setLoginUid = true;
         pamMount = false;
+        startSession = true;
       };
     };
 
