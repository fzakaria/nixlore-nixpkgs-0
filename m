From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tkey-ssh-agent: Set ldflags for version
Date: Wed, 12 Nov 2025 22:01:43 +0000
Message-ID: <461060.patch.ad9714410e3f@nixpkgs.nixlore.dev>
In-Reply-To: <461060@nixpkgs.nixlore.dev>
References: <461060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461060/commits/ad9714410e3f427de049ddbeca7dfd3779cafdce
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index d4d509098bc9..75df2b843ee7 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -24,6 +24,11 @@ buildGoModule rec {
     "cmd/tkey-ssh-agent"
   ];
 
+  ldflags = [
+    "-w"
+    "-X main.version=${version}"
+  ];
+
   passthru = {
     updateScript = gitUpdater { rev-prefix = "v"; };
     tests = {
