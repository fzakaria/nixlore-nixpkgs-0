From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/audit: fix journald test
Date: Sat, 09 Aug 2025 12:45:10 +0000
Message-ID: <432238.r3102944602@nixpkgs.nixlore.dev>
In-Reply-To: <432238@nixpkgs.nixlore.dev>
References: <432238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432238#pullrequestreview-3102944602
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of nits, the overall changes look very sensible.

```diff
diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 2dea938acc7b..036ce9c01cae 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -202,7 +202,7 @@ in
       }
     ];
 
-    # Starting auditd should also enable loading the audit rules..
+    # Starting the userspace daemon should also enable audit in the kernel
     security.audit.enable = lib.mkDefault true;
 
     # setting this to anything other than /etc/audit/plugins.d will break, so we pin it here
```
This comment is now inaccurate and should reflect the `auditd` module is *only* the user space daemon.


```diff
diff --git a/nixos/tests/audit.nix b/nixos/tests/audit.nix
index 7f1280060824..074af12b4c5f 100644
--- a/nixos/tests/audit.nix
+++ b/nixos/tests/audit.nix
@@ -33,8 +33,10 @@
     machine.wait_for_unit("audit-rules.service")
     machine.wait_for_unit("auditd.service")
 
-    with subtest("Audit subsystem gets enabled"):
-      assert "enabled 1" in machine.succeed("auditctl -s")
+    with subtest("Audit subsystem gets enabled with correct backlog limits"):
+      audit_status = machine.succeed("auditctl -s")
+      assert "enabled 1" in audit_status, "expected audit to be enabled"
+      assert "backlog_limit 1024" in audit_status, "expected backlog limit 1024"
 
     with subtest("unix socket plugin activated"):
       machine.succeed("stat /var/run/audispd_events")
```
the `backlog_limit` being different from kernel default might warrant a test to make sure its picked up correctly. Otherwise we might miss if e.g. the kernel flag is renamed or something like that.
