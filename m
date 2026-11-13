From: "trvorth" <trvorth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] voiceio: document why VOICEIO_SYSTEM_PYTHON is pinned
Date: Fri, 13 Nov 2026 04:02:25 +0000
Message-ID: <587500.patch.81fc9f21ed78@nixpkgs.nixlore.dev>
In-Reply-To: <587500@nixpkgs.nixlore.dev>
References: <587500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587500/commits/81fc9f21ed787a0a2ae9400eabffe58e846bd4fe
X-GitHub-Login: trvorth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vo/voiceio/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/vo/voiceio/package.nix b/pkgs/by-name/vo/voiceio/package.nix
index 90f03223f232..77e6d4752c9a 100644
--- a/pkgs/by-name/vo/voiceio/package.nix
+++ b/pkgs/by-name/vo/voiceio/package.nix
@@ -106,6 +106,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       libayatana-appindicator
       pango.out
     ])
+    # Pin the interpreter explicitly: upstream's find_system_python() probes
+    # /usr/bin/python3 and /run/current-system/sw/bin/python3 before
+    # sys.executable, so without this the GObject subprocesses could select a
+    # different Python than the one voiceio is installed in.
     "--set"
     "VOICEIO_SYSTEM_PYTHON"
     (lib.getExe systemPython)
