From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/frigate: request only main process to terminate
Date: Sun, 18 Oct 2026 22:43:15 +0000
Message-ID: <575771.patch.59a8c93faf29@nixpkgs.nixlore.dev>
In-Reply-To: <575771@nixpkgs.nixlore.dev>
References: <575771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575771/commits/59a8c93faf29e8f84f78a52734eea8ee0b607776
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Frigate has a large tree of subprocesses and the default
KillMode=control-group will ruin its termination implementation, making
the main process hang waiting for a signal from a manager process which
itself is already dead. This would lead to very slow system switches or
machine reboots as frigate would always and reliably exit only after
systemd would SIGKILL everything in the cgroup (multiple minutes of
delay.)

KillMode=mixed implements exactly the termination behaviour that frigate
anticipates (and expects to deal with in its container-first deployment
scheme.)
---
 nixos/modules/services/video/frigate.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/frigate.nix b/nixos/modules/services/video/frigate.nix
index ecea71abbc36..974d4eebcedb 100644
--- a/nixos/modules/services/video/frigate.nix
+++ b/nixos/modules/services/video/frigate.nix
@@ -774,6 +774,7 @@ in
         ];
         EnvironmentFile = [ "-/run/frigate/ffmpeg-env" ];
         ExecStart = "${cfg.package.python.interpreter} -m frigate";
+        KillMode = "mixed";
         Restart = "on-failure";
         SyslogIdentifier = "frigate";
 
