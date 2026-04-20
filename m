From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/15] nixos/drawterm: fix `machine` usage deprecation
Date: Mon, 20 Apr 2026 20:15:51 +0000
Message-ID: <511859.patch.42ae5b83cba0@nixpkgs.nixlore.dev>
In-Reply-To: <511859@nixpkgs.nixlore.dev>
References: <511859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511859/commits/42ae5b83cba0a365ae2adcf9119e7781dd9e6911
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to define the variable `machine` here, that seems cleaner than
writing `${name}.method()` everywhere.
---
 nixos/tests/drawterm.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/drawterm.nix b/nixos/tests/drawterm.nix
index da4ba293990b..e4da864bff7f 100644
--- a/nixos/tests/drawterm.nix
+++ b/nixos/tests/drawterm.nix
@@ -49,6 +49,8 @@ let
         enableOCR = true;
 
         testScript = ''
+          machine = ${name}
+
           @polling_condition
           def drawterm_running():
               machine.succeed("pgrep drawterm")
