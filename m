From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/jellyfin: tests: Log `systemd-analyze` output
Date: Tue, 09 Dec 2025 13:04:55 +0000
Message-ID: <469282.patch.bde0dc3f0734@nixpkgs.nixlore.dev>
In-Reply-To: <469282@nixpkgs.nixlore.dev>
References: <469282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469282/commits/bde0dc3f07344b573797411bb2034eab1517e9ae
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/jellyfin.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/jellyfin.nix b/nixos/tests/jellyfin.nix
index e8fb233bccd5..1e648830f079 100644
--- a/nixos/tests/jellyfin.nix
+++ b/nixos/tests/jellyfin.nix
@@ -154,5 +154,7 @@
 
           if duration.strip() != "5.000000":
               raise Exception("Downloaded video has wrong duration")
+
+      machine.log(machine.succeed("systemd-analyze security jellyfin.service | grep -v '✓'"))
     '';
 }
