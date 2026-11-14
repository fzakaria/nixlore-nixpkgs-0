From: "Ingo Reitz" <9l@9lo.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-root-cmds: disable broken check
Date: Sat, 14 Nov 2026 19:47:00 +0000
Message-ID: <588316.patch.127c602c9763@nixpkgs.nixlore.dev>
In-Reply-To: <588316@nixpkgs.nixlore.dev>
References: <588316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588316/commits/127c602c97632ea8975b35774c31cbfd519492c3
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/u-/u-root-cmds/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/u-/u-root-cmds/package.nix b/pkgs/by-name/u-/u-root-cmds/package.nix
index e5d0053929fa..4d0d19631be2 100644
--- a/pkgs/by-name/u-/u-root-cmds/package.nix
+++ b/pkgs/by-name/u-/u-root-cmds/package.nix
@@ -203,6 +203,7 @@ u-root.overrideAttrs (prevAttrs: {
     rm cmds/core/mkdir/*_test.go # Error: Mode = 'drwxr-xr-x', want: 'dgrwxrwxrwx'
     rm cmds/core/netcat/*_test.go # Error: parseRemoteAddr(tcp, ::1) = [::1 localhost], want a subset of [::1 ip6-localhost]
     rm cmds/exp/bzimage/*_test.go # Error: compressed KernelCode too big: was 611116, now 611124
+    rm cmds/core/netstat/*_test.go # Fails due to dependence on udplite which was removed from the kernel
   '';
 
   meta = (lib.removeAttrs prevAttrs.meta [ "mainProgram" ]) // {
