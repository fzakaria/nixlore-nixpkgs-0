From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beekeeper-studio: fix `runtimeDependencies.tests` eval
Date: Mon, 26 Oct 2026 21:12:00 +0000
Message-ID: <579394.patch.7fc9f534e0d3@nixpkgs.nixlore.dev>
In-Reply-To: <579394@nixpkgs.nixlore.dev>
References: <579394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579394/commits/7fc9f534e0d36f6f38fae53f4e275b581f266da2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the chnage the eval fails on `master` as:

```
$ NIXPKGS_ALLOW_INSECURE=1 nix build --no-link -f. beekeeper-studio.runtimeDependencies.tests
error:
       … while evaluating the attribute 'systemd-nspawn-configfile'
         at pkgs/os-specific/linux/systemd/default.nix:849:11:
          848|           systemd-nspawn
          849|           systemd-nspawn-configfile
             |           ^
          850|           systemd-oomd

       error: attribute 'systemd-nspawn-configfile' missing
       at pkgs/os-specific/linux/systemd/default.nix:849:11:
          848|           systemd-nspawn
          849|           systemd-nspawn-configfile
             |           ^
          850|           systemd-oomd
```
---
 pkgs/os-specific/linux/systemd/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index fc9c49518642..31541a0eca4b 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -846,7 +846,6 @@ stdenv.mkDerivation (finalAttrs: {
           systemd-networkd-vrf
           systemd-no-tainted
           systemd-nspawn
-          systemd-nspawn-configfile
           systemd-oomd
           systemd-portabled
           systemd-pstore
