From: "Oleksandr Usov" <a.s.usov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/58] nixos/bash: don't explicitly set checkwinsize in bash profile
Date: Mon, 01 Dec 2025 12:08:58 +0000
Message-ID: <466791.patch.1bf26ed896e4@nixpkgs.nixlore.dev>
In-Reply-To: <466791@nixpkgs.nixlore.dev>
References: <466791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466791/commits/1bf26ed896e4d995408bba53f1a9a6be6aed9d16
X-GitHub-Login: K900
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
 
