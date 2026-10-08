From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: default withLdns to false
Date: Thu, 08 Oct 2026 13:23:54 +0000
Message-ID: <571725.patch.0e0e7648c15b@nixpkgs.nixlore.dev>
In-Reply-To: <571725@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725/commits/0e0e7648c15bdfe55bd8eb11291b8cffd55c8cfa
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldns support can be used by openssh to perform in-process DNSSEC
validation for ValidateHostKeyDNS=, but doing so also requires
configuration of non-standard /etc/resolv.conf options that NixOS
doesn't support.
---
 pkgs/tools/networking/openssh/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index 2d59895f0dec..674cc17ea202 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -30,7 +30,7 @@
   libredirect,
   etcDir ? null,
   withKerberos ? false,
-  withLdns ? true,
+  withLdns ? false,
   withSelinux ? false,
   libselinux,
   krb5,
