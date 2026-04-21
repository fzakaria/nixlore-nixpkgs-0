From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: skip failing test on hydra
Date: Tue, 21 Apr 2026 16:42:48 +0000
Message-ID: <512137.patch.196ac983ab88@nixpkgs.nixlore.dev>
In-Reply-To: <512137@nixpkgs.nixlore.dev>
References: <512137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512137/commits/196ac983ab882e77eb0b94e9f43553681fd27a4e
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant test failed twice on Hydra [1], while local builds work
fine. Skipping for now.

[1] https://hydra.nixos.org/build/326734886
---
 pkgs/by-name/de/deno/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index 08ac8a183296..cab32e80fc24 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -198,6 +198,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # Wants to access /etc/resolv.conf: https://github.com/hickory-dns/hickory-dns/issues/2959
     "--skip=tests::test_userspace_resolver"
+
+    # Failed repeatedly on Hydra for x86_64-linux. Flaky?
+    "--skip=uv_compat::tests::tty_reset_mode_restores_termios"
   ];
 
   __darwinAllowLocalNetworking = true;
