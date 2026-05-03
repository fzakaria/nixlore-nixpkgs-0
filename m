From: "Dom Rodriguez" <shymega@shymega.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: Add extra substitution for `bashcompletiondir` in M4 script
Date: Sun, 03 May 2026 20:55:22 +0000
Message-ID: <516228.patch.b8a5feeda0ce@nixpkgs.nixlore.dev>
In-Reply-To: <516228@nixpkgs.nixlore.dev>
References: <516228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516228/commits/b8a5feeda0cec415ac772f41a016e8cf12a445f4
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, on some particular setups, the M4 script called during the
`configurePhase`, tries to write to
`/usr/share/bash-completion/completions`, which is impossible in the
sandbox.
---
 pkgs/os-specific/linux/zfs/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index ea017985f78e..c6e22bfe6485 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -145,6 +145,10 @@ let
             --replace-fail \"PATH=/bin:/sbin:/usr/bin:/usr/sbin\" \
             \"PATH=/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin\"
 
+          substituteInPlace ./config/zfs-build.m4 \
+            --replace-fail "bashcompletiondir=/usr/share/bash-completion/completions" \
+              "bashcompletiondir=$out/share/bash-completion/completions"
+
           substituteInPlace ./config/zfs-build.m4 \
             --replace-fail "bashcompletiondir=/etc/bash_completion.d" \
               "bashcompletiondir=$out/share/bash-completion/completions"
