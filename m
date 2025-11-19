From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/bash: don't explicitly set checkwinsize in bash profile
Date: Wed, 19 Nov 2025 22:40:22 +0000
Message-ID: <463317.patch.1bf26ed896e4@nixpkgs.nixlore.dev>
In-Reply-To: <463317@nixpkgs.nixlore.dev>
References: <463317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463317/commits/1bf26ed896e4d995408bba53f1a9a6be6aed9d16
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since bash5 it's enabled by default.
---
 nixos/modules/programs/bash/bash.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/programs/bash/bash.nix b/nixos/modules/programs/bash/bash.nix
index b21822369a51..526f89a00c6a 100644
--- a/nixos/modules/programs/bash/bash.nix
+++ b/nixos/modules/programs/bash/bash.nix
@@ -141,9 +141,6 @@ in
       loginShellInit = cfge.loginShellInit;
 
       interactiveShellInit = ''
-        # Check the window size after every command.
-        shopt -s checkwinsize
-
         # Disable hashing (i.e. caching) of command lookups.
         set +h
 
