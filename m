From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release-combined: remove gitlab.runner test as release blocker
Date: Tue, 20 Jan 2026 09:31:17 +0000
Message-ID: <481898.patch.2a1a868c03dd@nixpkgs.nixlore.dev>
In-Reply-To: <481898@nixpkgs.nixlore.dev>
References: <481898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481898/commits/2a1a868c03dd08cba50b69d0e07ab973b7c39fef
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We never agreed on adding the new GitLab runner test as release blocker
and I don't want this relatively new test already blocking.
Currently, it fails because of timeouts [1] and I don't feel we have the
knowledge and time in the team to fix it fast enough when it blocks a
channel.

[1]: https://hydra.nixos.org/build/319565492
---
 nixos/release-combined.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index f2bad26fcde8..ec2772470689 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -99,7 +99,6 @@ rec {
         (onFullSupported "nixos.tests.firewall")
         (onFullSupported "nixos.tests.fontconfig-default-fonts")
         (onFullSupported "nixos.tests.gitlab.gitlab")
-        (onFullSupported "nixos.tests.gitlab.runner")
         (onFullSupported "nixos.tests.gnome")
         (onSystems [ "x86_64-linux" ] "nixos.tests.hibernate")
         (onFullSupported "nixos.tests.i3wm")
