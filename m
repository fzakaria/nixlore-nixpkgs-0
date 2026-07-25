From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] greetd: add systemd service
Date: Sat, 25 Jul 2026 16:42:20 +0000
Message-ID: <545674.patch.a1a88144c81f@nixpkgs.nixlore.dev>
In-Reply-To: <545674@nixpkgs.nixlore.dev>
References: <545674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545674/commits/a1a88144c81fb1e1f5ce291994592893194697e2
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/greetd/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gr/greetd/package.nix b/pkgs/by-name/gr/greetd/package.nix
index c2dfaf7ac8de..df39fdb49539 100644
--- a/pkgs/by-name/gr/greetd/package.nix
+++ b/pkgs/by-name/gr/greetd/package.nix
@@ -36,6 +36,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
       rm "$f"
     done
     installManPage man/*
+
+    substituteInPlace greetd.service --replace-fail ExecStart= ExecStart=$out/bin/
+    install -Dm444 greetd.service -t $out/lib/systemd/system
   '';
 
   passthru.updateScript = nix-update-script { };
