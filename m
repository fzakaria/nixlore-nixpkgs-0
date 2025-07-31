From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/faster-whisper: set huggingface home
Date: Thu, 31 Jul 2025 23:58:57 +0000
Message-ID: <429984.patch.0ed62e5f9496@nixpkgs.nixlore.dev>
In-Reply-To: <429984@nixpkgs.nixlore.dev>
References: <429984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429984/commits/0ed62e5f94962d4e61dbece4782f29056d62e60b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the global prefix for all cache dirs. Everything the library
downloads is expendable, since faster-whisper copies the results over
into `/var/lib/wyoming/faster-whisper/`.

Since that makes the data redundant `/tmp` is preferable to `/var/cache`.

Fixes: #429974
---
 .../services/home-automation/wyoming/faster-whisper.nix        | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
index 26f7955d9b08..928104c497e5 100644
--- a/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
+++ b/nixos/modules/services/home-automation/wyoming/faster-whisper.nix
@@ -300,7 +300,8 @@ in
             "multi-user.target"
           ];
           # https://github.com/rhasspy/wyoming-faster-whisper/issues/27
-          environment."HF_HUB_CACHE" = "/tmp";
+          # https://github.com/NixOS/nixpkgs/issues/429974
+          environment."HF_HOME" = "/tmp";
           serviceConfig = {
             DynamicUser = true;
             User = "wyoming-faster-whisper";
