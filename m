From: "nikstur" <nikstur@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/39] nixos/profiles/bashless: re-enable systemd-timesyncd
Date: Wed, 15 Oct 2025 12:29:34 +0000
Message-ID: <452239.patch.7fe74bb8335f@nixpkgs.nixlore.dev>
In-Reply-To: <452239@nixpkgs.nixlore.dev>
References: <452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452239/commits/7fe74bb8335f8fcca4f59585d43efc05812cdd53
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-timesyncd is now bashless and can thus re-enabled in the
bashless profile.
---
 nixos/modules/profiles/bashless.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/bashless.nix b/nixos/modules/profiles/bashless.nix
index b6764a92f4f8..171a695809bf 100644
--- a/nixos/modules/profiles/bashless.nix
+++ b/nixos/modules/profiles/bashless.nix
@@ -36,8 +36,6 @@
   systemd.shutdownRamfs.enable = lib.mkDefault false;
   # Relies on the gzip command which depends on bash
   services.logrotate.enable = lib.mkDefault false;
-  # Service relies on bash scripts
-  services.timesyncd.enable = lib.mkDefault false;
 
   # Check that the system does not contain a Nix store path that contains the
   # string "bash".
