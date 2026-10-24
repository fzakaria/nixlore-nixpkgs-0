From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssh: default withLdns to false
Date: Sat, 24 Oct 2026 14:11:12 +0000
Message-ID: <578329.patch.79d69b223cd7@nixpkgs.nixlore.dev>
In-Reply-To: <578329@nixpkgs.nixlore.dev>
References: <578329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578329/commits/79d69b223cd709bb8cede093ed13bcd187599728
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ldns support can be used by openssh to perform in-process DNSSEC
validation for ValidateHostKeyDNS=, but doing so also requires
configuration of non-standard /etc/resolv.conf options that NixOS
doesn't support.

(cherry picked from commit 0e0e7648c15bdfe55bd8eb11291b8cffd55c8cfa)
---
 pkgs/tools/networking/openssh/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
index d93f51d24cfd..c95ffbd75faa 100644
--- a/pkgs/tools/networking/openssh/common.nix
+++ b/pkgs/tools/networking/openssh/common.nix
@@ -30,7 +30,7 @@
   libredirect,
   etcDir ? null,
   withKerberos ? false,
-  withLdns ? true,
+  withLdns ? false,
   krb5,
   libfido2,
   libxcrypt,
