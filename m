From: "Tobias M" <tobias@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/samba-wsdd: Add to Samba slice
Date: Tue, 14 Oct 2025 12:50:56 +0000
Message-ID: <451943.patch.62d418974321@nixpkgs.nixlore.dev>
In-Reply-To: <451943@nixpkgs.nixlore.dev>
References: <451943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451943/commits/62d418974321c928e954081d26830c242ac4a902
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the samba-wsdd service to the system-samba slice, same as the other
Samba services.
---
 nixos/modules/services/network-filesystems/samba-wsdd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/network-filesystems/samba-wsdd.nix b/nixos/modules/services/network-filesystems/samba-wsdd.nix
index 22c4f503109f..861dc2bb5a0f 100644
--- a/nixos/modules/services/network-filesystems/samba-wsdd.nix
+++ b/nixos/modules/services/network-filesystems/samba-wsdd.nix
@@ -101,6 +101,7 @@ in
                                 ${lib.optionalString cfg.discovery "--discovery --listen '${cfg.listen}'"} \
                                 ${lib.escapeShellArgs cfg.extraOptions}
         '';
+        Slice = "system-samba.slice";
         # Runtime directory and mode
         RuntimeDirectory = "wsdd";
         RuntimeDirectoryMode = "0750";
