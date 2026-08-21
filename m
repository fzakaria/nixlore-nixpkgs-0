From: "Simonas Kazlauskas" <git@kazlauskas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: always attempt to restart these services
Date: Fri, 21 Aug 2026 13:35:26 +0000
Message-ID: <555066.patch.21cca471ff47@nixpkgs.nixlore.dev>
In-Reply-To: <555066@nixpkgs.nixlore.dev>
References: <555066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555066/commits/21cca471ff476804615e1a34702717a564b70ae8
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crowdsec services can be security critical and at the same time they
can readily fail to start whenever the networking is flaky with errors
such as

```
crowdsec-setup[79009]: Error: cscli hub update: failed to update hub:
  failed http request for https://cdn-hub.crowdsec.net/crowdsecurity/master/.index.json: ...
```

which can easily happen during boot or system activation (despite the
wait for network service dependency.) Similarly the firewall bouncer
then fails to find the main crowdsec service and fails as well.

Restarts have been setup with some backoff, so that early on the
restarts are attempted more frequently thus reducing the exposure
duration, but decaying down to 2 minutes between restarts to avoid
extensive resource use if the issues take a long time to resolve.

I chose to set `Restart=always` due to security focused nature of the
service (I personally want it running no matter what code the service
happens to exit with.)
---
 .../modules/services/security/crowdsec-firewall-bouncer.nix  | 4 ++++
 nixos/modules/services/security/crowdsec.nix                 | 5 ++++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index ef18582a86e9..8f10e9d9ef1f 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -349,6 +349,10 @@ in
               DynamicUser = true;
               RuntimeDirectory = runtime-dir-name;
 
+              Restart = "always";
+              RestartSec = 1;
+              RestartSteps = 20;
+              RestartMaxDelaySec = 120;
               LockPersonality = true;
               PrivateDevices = true;
               ProcSubset = "pid";
diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
index 78d861604dad..9adc2da4d1ab 100644
--- a/nixos/modules/services/security/crowdsec.nix
+++ b/nixos/modules/services/security/crowdsec.nix
@@ -770,7 +770,10 @@ in
             User = cfg.user;
             Group = cfg.group;
             Type = "notify";
-            RestartSec = 60;
+            Restart = "always";
+            RestartSec = 1;
+            RestartSteps = 20;
+            RestartMaxDelaySec = 120;
             LimitNOFILE = 65536;
             NoNewPrivileges = true;
             LockPersonality = true;
