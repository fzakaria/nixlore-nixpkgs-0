From: "John Soo" <johh.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tpm2-tss: Fix build on darwin
Date: Mon, 09 Mar 2026 22:58:51 +0000
Message-ID: <498383.patch.12979e3acabe@nixpkgs.nixlore.dev>
In-Reply-To: <498383@nixpkgs.nixlore.dev>
References: <498383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498383/commits/12979e3acabeffcc72c49b8f9436c1d3517f2d5b
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Always ensure $out/etc/tpm2-tss exists lest writing
fapi-config-test.json fail (when fapi is disabled on darwin).
---
 pkgs/development/libraries/tpm2-tss/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
index bde0f5da0f73..b4bce91d0878 100644
--- a/pkgs/development/libraries/tpm2-tss/default.nix
+++ b/pkgs/development/libraries/tpm2-tss/default.nix
@@ -151,6 +151,8 @@ stdenv.mkDerivation (finalAttrs: {
     # users/groups which aren't guaranteed to exist on the system.
     rm -R $out/lib/udev
 
+    mkdir -p $out/etc/tpm2-tss
+
     # write fapi-config suitable for testing
     cat > $out/etc/tpm2-tss/fapi-config-test.json <<EOF
     {
