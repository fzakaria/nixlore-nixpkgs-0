From: "maxicode2" <65052855+maxicode2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playit-agent: init at 0.16.3
Date: Sun, 19 Oct 2025 07:15:35 +0000
Message-ID: <453451.patch.a4bbc208bd71@nixpkgs.nixlore.dev>
In-Reply-To: <453451@nixpkgs.nixlore.dev>
References: <453451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453451/commits/a4bbc208bd7185592145b544fc95828d8822d97e
X-GitHub-Login: maxicode2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playit-agent/package.nix | 35 ++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/pl/playit-agent/package.nix

diff --git a/pkgs/by-name/pl/playit-agent/package.nix b/pkgs/by-name/pl/playit-agent/package.nix
new file mode 100644
index 000000000000..a34430dd3a49
--- /dev/null
+++ b/pkgs/by-name/pl/playit-agent/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "playit-agent";
+  version = "0.16.3";
+
+  src = fetchFromGitHub {
+    owner = "playit-cloud";
+    repo = "playit-agent";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-i+v1oyssmeOoMXcyJ8nnS0nTwfKJXXIiIu3KAXBzH1I=";
+  };
+
+  cargoHash = "sha256-Y29Ktb/Vpwdy988pm1PHWmHeHtfsiAGHQLpQ8AZo0L4=";
+
+  checkFlags = [
+    # these tests require network access
+    "--skip=utils::name_lookup::test::test_lookup"
+    "--skip=ping_tool::test::test_ping"
+  ];
+
+  meta = {
+    description = "Tunnel client for playit.gg";
+    homepage = "https://playit.gg";
+    changelog = "https://github.com/playit-cloud/playit-agent/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ maxicode ];
+    mainProgram = "playit-cli";
+    platforms = lib.platforms.all;
+  };
+})
