From: "tarzst" <git.3myp3@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dmemcg-booster: init at 0.1.3
Date: Mon, 24 Aug 2026 07:14:01 +0000
Message-ID: <555970.patch.5cf1f8816645@nixpkgs.nixlore.dev>
In-Reply-To: <555970@nixpkgs.nixlore.dev>
References: <555970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555970/commits/5cf1f88166458bd361d2c11daf82030b46e12b67
X-GitHub-Login: name-tar-xz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmemcg-booster/package.nix | 48 ++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/dm/dmemcg-booster/package.nix

diff --git a/pkgs/by-name/dm/dmemcg-booster/package.nix b/pkgs/by-name/dm/dmemcg-booster/package.nix
new file mode 100644
index 000000000000..b201f37d974c
--- /dev/null
+++ b/pkgs/by-name/dm/dmemcg-booster/package.nix
@@ -0,0 +1,48 @@
+{
+  rustPlatform,
+  fetchFromGitLab,
+  dbus,
+  pkg-config,
+  nix-update-script,
+  lib,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "dmemcg-booster";
+  version = "0.1.3";
+  cargoHash = "sha256-NHK4734Jvi4RJieGn0RjYU0PzQFqaE4exHG77dmukig=";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.steamos.cloud";
+    owner = "holo";
+    repo = "dmemcg-booster";
+    tag = finalAttrs.version;
+    hash = "sha256-JDT+JKxgaETinIHiP0Pqb7fPNrvcI6AQu90nmoA/YuI=";
+  };
+
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [ dbus.dev ];
+
+  installPhase = ''
+    install -Dm755 target/x86_64-unknown-linux-gnu/release/dmemcg-booster "$out/bin/dmemcg-booster"
+
+    # Set up systemd services
+    install -Dm644 dmemcg-booster-system.service "$out/lib/systemd/system/dmemcg-booster-system.service"
+    install -Dm644 dmemcg-booster-user.service "$out/lib/systemd/user/dmemcg-booster-user.service"
+  '';
+  postFixup = ''
+    substituteInPlace $out/lib/systemd/{system/dmemcg-booster-system.service,user/dmemcg-booster-user.service} \
+      --replace-fail "/usr/bin/dmemcg-booster" "$out/bin/dmemcg-booster"
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    mainProgram = "dmemcg-booster";
+    description = "Service for enabling and controlling dmem cgroup limits for boosting foreground games";
+    license = lib.licenses.mit;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ name-tar-xz ];
+  };
+})
