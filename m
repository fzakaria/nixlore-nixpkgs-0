From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] linux/common-config: enable IMA
Date: Fri, 20 Feb 2026 00:31:58 +0000
Message-ID: <492308.patch.68496978be9b@nixpkgs.nixlore.dev>
In-Reply-To: <492308@nixpkgs.nixlore.dev>
References: <492308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492308/commits/68496978be9ba99303e3740c7c6c42f4fbe16b42
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not enable IMA appraisal or measurement without any IMA
policies written, it just enables the usage of IMA with the stock NixOS
kernels.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 5d45d4526774..b25e671d49df 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -827,6 +827,8 @@ let
       # and enforce signatures which we don't do by default.
       SECURITY_LOCKDOWN_LSM = no;
 
+      IMA = yes;
+
       # provides a register of persistent per-UID keyrings, useful for encrypting storage pools in stratis
       PERSISTENT_KEYRINGS = yes;
       # enable temporary caching of the last request_key() result
