From: "Jeremy Fleischman" <jeremyfleischman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_nixos/doc:_note_that_`/dev/net`_is_required_for_nsp?= =?utf-8?q?awn=E2=86=94qemu_networking?=
Date: Tue, 24 Mar 2026 11:25:14 +0000
Message-ID: <503006.patch.1f8668e21c39@nixpkgs.nixlore.dev>
In-Reply-To: <503006@nixpkgs.nixlore.dev>
References: <503006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503006/commits/1f8668e21c3994f530b03f76f9ca5287c5d79ef8
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This requirement is noted in the original PR that added this
infrastructure: <https://github.com/NixOS/nixpkgs/pull/478109>, but
didn't make it into the docs.
---
 nixos/doc/manual/development/running-nixos-tests.section.md | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/doc/manual/development/running-nixos-tests.section.md b/nixos/doc/manual/development/running-nixos-tests.section.md
index dac7f97a2c4d..e15ff53074d9 100644
--- a/nixos/doc/manual/development/running-nixos-tests.section.md
+++ b/nixos/doc/manual/development/running-nixos-tests.section.md
@@ -41,6 +41,7 @@ configured with the following settings:
       "auto-allocate-uids"
       "cgroups"
     ];
+    sandbox-paths = [ "/dev/net" ]; # to make nspawn↔qemu networking work
   };
 }
 ```
