From: "mahmoud" <moud.elsh@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lichess-bot: init at 2025.12.23.1
Date: Mon, 29 Dec 2025 10:39:37 +0000
Message-ID: <475008.patch.c5601ea0ef45@nixpkgs.nixlore.dev>
In-Reply-To: <475008@nixpkgs.nixlore.dev>
References: <475008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475008/commits/c5601ea0ef4595f4ce0200b67c80322d0aa0085c
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lichess-bot/package.nix | 55 +++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/li/lichess-bot/package.nix

diff --git a/pkgs/by-name/li/lichess-bot/package.nix b/pkgs/by-name/li/lichess-bot/package.nix
new file mode 100644
index 000000000000..409d61f98502
--- /dev/null
+++ b/pkgs/by-name/li/lichess-bot/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "lichess-bot";
+  version = "2025.12.23.1";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "lichess-bot-devs";
+    repo = "lichess-bot";
+    rev = "6ea42dfaffa65efea0da09d94b058853d724a989";
+    hash = "sha256-G8DiW96mRnvmmmRALRcYDnjLilQIRqH5m6+aTluhohI=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    chess
+    pyyaml
+    requests
+    backoff
+    rich
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    substituteInPlace "lib/lichess_bot.py" \
+      --replace 'open("lib/versioning.yml")' \
+                'open("'$out'/share/lichess-bot/lib/versioning.yml")'
+
+
+    mkdir -p "$out"/{bin,share/lichess-bot}
+    cp -R . $out/share/lichess-bot
+
+    makeWrapper ${python3Packages.python.interpreter} $out/bin/lichess-bot \
+      --set PYTHONPATH "$PYTHONPATH:$out/share/lichess-bot" \
+      --add-flags "$out/share/lichess-bot/lichess-bot.py"
+    echo $out > $out/my_dir.txt
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Bridge between lichess.org and bots";
+    homepage = "https://github.com/lichess-bot-devs/lichess-bot";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ mse63 ];
+    platforms = lib.platforms.unix;
+    mainProgram = "lichess-bot";
+  };
+
+}
