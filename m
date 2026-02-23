From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.mpv: ensure /etc/mpv/mpv.conf is loaded
Date: Mon, 23 Feb 2026 22:10:54 +0000
Message-ID: <493464.patch.a761838c48db@nixpkgs.nixlore.dev>
In-Reply-To: <493464@nixpkgs.nixlore.dev>
References: <493464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493464/commits/a761838c48dbb9ae4e6d4a784f56211d456b543d
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpv.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/mpv.nix b/nixos/tests/mpv.nix
index 07d8b9fb3b96..6934dbc35d45 100644
--- a/nixos/tests/mpv.nix
+++ b/nixos/tests/mpv.nix
@@ -16,9 +16,14 @@ in
           scripts = [ pkgs.mpvScripts.simple-mpv-webui ];
         })
       ];
+
+      environment.etc."mpv/mpv.conf".text = ''
+        [nixos-test-profile]
+      '';
     };
 
   testScript = ''
+    machine.succeed("mpv --profile=help | grep -F nixos-test-profile")
     machine.execute("set -m; mpv --script-opts=webui-port=${port} --idle=yes >&2 &")
     machine.wait_for_open_port(${port})
     assert "<title>simple-mpv-webui" in machine.succeed("curl -s localhost:${port}")
