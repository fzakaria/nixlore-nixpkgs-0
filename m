From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wrappers: explicitly set RestrictSUIDSGID = false
Date: Sun, 20 Jul 2025 10:43:53 +0000
Message-ID: <426882.patch.5e872a497448@nixpkgs.nixlore.dev>
In-Reply-To: <426882@nixpkgs.nixlore.dev>
References: <426882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426882/commits/5e872a497448f8c03d13a45996de60afa27da013
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures the wrapper setup service has permissions
to create suid/sgid files, even if `DefaultRestrictSUIDSGID`
is set in system.conf. `DefaultRestrictSUIDSGID` is
a new feature coming in systemd 258 [1].

[1] https://github.com/systemd/systemd/pull/38126
---
 nixos/modules/security/wrappers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 3f861ef7a257..cc1810c534bc 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -318,6 +318,7 @@ in
         "/nix/store"
         "/run/wrappers"
       ];
+      serviceConfig.RestrictSUIDSGID = false;
       serviceConfig.Type = "oneshot";
       script = ''
         chmod 755 "${parentWrapperDir}"
