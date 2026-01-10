From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmTools: Re-export qemuCommandLinux
Date: Sat, 10 Jan 2026 03:10:04 +0000
Message-ID: <478615.patch.f5ce33f30f65@nixpkgs.nixlore.dev>
In-Reply-To: <478615@nixpkgs.nixlore.dev>
References: <478615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478615/commits/f5ce33f30f654bc8c02853b42920220f4ffb3427
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was un-exported in db467c36ec3a8054fcc68777b5ab842f625057f7, but
that breaks disko [1] and lvm2 [2].

[1] https://github.com/nix-community/disko/blob/916506443ecd0d0b4a0f4cf9d40a3c22ce39b378/lib/make-disk-image.nix#L296
[2] https://github.com/lvmteam/lvm2/blob/6e208b81ec587434097de3207fbd1ecd7a0afb8c/nix/default.nix#L136
---
 pkgs/build-support/vm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
index 73325c0d81eb..cf5c72b001c2 100644
--- a/pkgs/build-support/vm/default.nix
+++ b/pkgs/build-support/vm/default.nix
@@ -1603,6 +1603,7 @@ in
     makeImageTestScript
     modulesClosure
     qemu
+    qemuCommandLinux
     rpmClosureGenerator
     rpmDistros
     runInLinuxImage
