From: "Will Badart" <will@willbadart.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: fix service name in `containers` description
Date: Wed, 25 Feb 2026 22:53:19 +0000
Message-ID: <494179.patch.99cee782aa66@nixpkgs.nixlore.dev>
In-Reply-To: <494179@nixpkgs.nixlore.dev>
References: <494179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494179/commits/99cee782aa6634362fde241f55ddc26787242e26
X-GitHub-Login: wbadart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In ba88db3cd332e439dd2090b64abb7b9942b5fc94, we switched from generating
individual units for each container (with names following the
`container-«name»` convention) to generating a single unit,
_parameterized_ by container name (`container@name`).

This quick documentation tweak ensures users who read the manual won't
be left wondering why their `container-X` service is missing from
systemd.
---
 nixos/modules/virtualisation/nixos-containers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index ad0121a48498..86f73f51e60b 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -932,7 +932,7 @@ in
       description = ''
         A set of NixOS system configurations to be run as lightweight
         containers.  Each container appears as a service
-        `container-«name»`
+        `container@«name»`
         on the host system, allowing it to be started and stopped via
         {command}`systemctl`.
       '';
