From: "Mihai Fufezan" <mihai@fufexan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/regreet: enable accounts-daemon service
Date: Tue, 12 May 2026 13:05:16 +0000
Message-ID: <519416.patch.2590a3ea7e1a@nixpkgs.nixlore.dev>
In-Reply-To: <519416@nixpkgs.nixlore.dev>
References: <519416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519416/commits/2590a3ea7e1af817e28408a93524ac3c22c03f1d
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reference https://github.com/NixOS/nixpkgs/pull/509861#issuecomment-4429820675
---
 nixos/modules/programs/regreet.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
index 800642e2087a..84781449a0c1 100644
--- a/nixos/modules/programs/regreet.nix
+++ b/nixos/modules/programs/regreet.nix
@@ -152,6 +152,9 @@ in
       theme_name = cfg.theme.name;
     };
 
+    # Needed to fetch accounts
+    services.accounts-daemon.enable = true;
+
     services.greetd = {
       enable = lib.mkDefault true;
       settings.default_session.command = lib.mkDefault "${pkgs.dbus}/bin/dbus-run-session ${lib.getExe pkgs.cage} ${lib.escapeShellArgs cfg.cageArgs} -- ${lib.getExe cfg.package}";
