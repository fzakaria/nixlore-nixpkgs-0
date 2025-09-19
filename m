From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/auditd: use service to ensure directory permissions
Date: Fri, 19 Sep 2025 09:04:08 +0000
Message-ID: <444275.patch.1a1a19666478@nixpkgs.nixlore.dev>
In-Reply-To: <444275@nixpkgs.nixlore.dev>
References: <444275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444275/commits/1a1a196664786ef086b870c1c66fc72f732a23f4
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/auditd.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
index 3c3c20280746..bbe22fa6a5bc 100644
--- a/nixos/modules/security/auditd.nix
+++ b/nixos/modules/security/auditd.nix
@@ -256,15 +256,18 @@ in
       };
     };
 
-    systemd.tmpfiles.packages = [ pkgs.audit.out ];
     systemd.packages = [ pkgs.audit.out ];
 
     systemd.services.auditd = {
       wantedBy = [ "multi-user.target" ];
 
       serviceConfig = {
+        # https://github.com/linux-audit/audit-userspace/pull/501
+        # set up audit directories using systemd service instead of tmpfiles
         LogsDirectory = "audit";
+        LogsDirectoryMode = "0700";
         RuntimeDirectory = "audit";
+        RuntimeDirectoryMode = "0755";
         ExecStart = [
           # the upstream unit does not allow symlinks, so clear and rewrite the ExecStart
           ""
