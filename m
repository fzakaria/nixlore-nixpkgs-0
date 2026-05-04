From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] !fixup nix.enable = true
Date: Mon, 04 May 2026 21:31:48 +0000
Message-ID: <516645.patch.85d36720bc71@nixpkgs.nixlore.dev>
In-Reply-To: <516645@nixpkgs.nixlore.dev>
References: <516645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516645/commits/85d36720bc71d94b91ad5e630f5f707090623131
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/harmonia.nix                        | 2 ++
 nixos/tests/hydra/common.nix                    | 1 +
 nixos/tests/installed-tests/flatpak-builder.nix | 1 +
 nixos/tests/rsyncd.nix                          | 2 ++
 4 files changed, 6 insertions(+)

diff --git a/nixos/tests/harmonia.nix b/nixos/tests/harmonia.nix
index d648cd2b00f0..9e8b756e74ed 100644
--- a/nixos/tests/harmonia.nix
+++ b/nixos/tests/harmonia.nix
@@ -18,6 +18,7 @@
 
       # check that extra-allowed-users is effective for harmonia
       nix.settings.allowed-users = [ ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 
     client01 = {
@@ -27,6 +28,7 @@
           "cache.example.com-1:eIGQXcGQpc00x6/XFcyacLEUmC07u4RAEHt5Y8vdglo="
         ];
       };
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
   };
 
diff --git a/nixos/tests/hydra/common.nix b/nixos/tests/hydra/common.nix
index 5726bbb0aff1..60c7143acc29 100644
--- a/nixos/tests/hydra/common.nix
+++ b/nixos/tests/hydra/common.nix
@@ -44,5 +44,6 @@
       };
       services.postfix.enable = true;
       nix.settings.substituters = [ ];
+      nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
     };
 }
diff --git a/nixos/tests/installed-tests/flatpak-builder.nix b/nixos/tests/installed-tests/flatpak-builder.nix
index 322a4b841378..d24aff453261 100644
--- a/nixos/tests/installed-tests/flatpak-builder.nix
+++ b/nixos/tests/installed-tests/flatpak-builder.nix
@@ -14,6 +14,7 @@ makeInstalledTest {
       with pkgs;
       [ flatpak-builder ] ++ flatpak-builder.installedTestsDependencies;
     virtualisation.diskSize = 2048;
+    nix.enable = true; # disabled by default. See all-tests.nix / tag(no-nix-by-default)
   };
 
   testRunnerFlags = [
diff --git a/nixos/tests/rsyncd.nix b/nixos/tests/rsyncd.nix
index 6fe658058389..732f1014d541 100644
--- a/nixos/tests/rsyncd.nix
+++ b/nixos/tests/rsyncd.nix
@@ -25,6 +25,8 @@
               };
             };
           };
+          # TODO: Remove dependency on nix. (Not needed, and I don't understand /nix/store above)
+          nix.enable = true;
         };
     in
     {
