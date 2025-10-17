From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/24] baikal: mark as broken
Date: Fri, 17 Oct 2025 13:44:13 +0000
Message-ID: <452933.patch.9120cb1f396e@nixpkgs.nixlore.dev>
In-Reply-To: <452933@nixpkgs.nixlore.dev>
References: <452933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452933/commits/9120cb1f396e977bab3f1e6b4bbaa66265a2b8bf
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff between expected and got path is

    --- /nix/store/7ci5x0qh7vzcqk7pnhdzbqcsr6mp0km3-baikal-composer-vendor-0.10.1/vendor/bin/sabredav	1970-01-01 01:00:01.000000000 +0100
    +++ /nix/store/1r5n9z4xkbs33zwbdz7sh2ys1vaqphc8-baikal-composer-vendor-0.10.1/vendor/bin/sabredav	1970-01-01 01:00:01.000000000 +0100
    @@ -7,7 +7,7 @@
         selfArg="$0"
     fi

    -self=$(realpath $selfArg 2> /dev/null)
    +self=$(realpath "$selfArg" 2> /dev/null)
     if [ -z "$self" ]; then
         self="$selfArg"
     fi

This is not explainable by the composer update. Hence, marking as broken
until the maintainers figure out a solution.
---
 pkgs/by-name/ba/baikal/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
index 32213d3922ff..08103ccf5225 100644
--- a/pkgs/by-name/ba/baikal/package.nix
+++ b/pkgs/by-name/ba/baikal/package.nix
@@ -21,5 +21,7 @@ php.buildComposerProject2 (finalAttrs: {
     homepage = "https://sabre.io/baikal/";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ wrvsrx ];
+    # vendorHash non-reproducible
+    broken = true;
   };
 })
