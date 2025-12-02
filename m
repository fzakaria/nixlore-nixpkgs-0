From: "Evelyn Chance" <6444703+drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Tue, 02 Dec 2025 22:10:32 +0000
Message-ID: <467290.patch.600857569ede@nixpkgs.nixlore.dev>
In-Reply-To: <467290@nixpkgs.nixlore.dev>
References: <467290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467290/commits/600857569ede2ecd00ccf8ddf520ec679ce947e4
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/cosmic-ext-extra-sessions/package.nix  | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix

diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
new file mode 100644
index 000000000000..0e8a1cd18afe
--- /dev/null
+++ b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenvNoCC,
+  nix-update-script,
+
+  systemd,
+  bash,
+  dbus,
+  cosmic-session,
+  niri,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "cosmic-ext-extra-sessions";
+  version = "0-unstable-2025-04-02";
+
+  src = fetchFromGitHub {
+    owner = "Drakulix";
+    repo = "cosmic-ext-extra-sessions";
+    rev = "66e065728d81eab86171e542dad08fb628c88494";
+    hash = "sha256-6JiWdBry63NrnmK3mt9gGSDAcyx/f6L5QsIgZSUakQI=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm0644 $src/niri/cosmic-ext-niri.desktop $out/share/wayland-sessions/cosmic-ext-niri.desktop
+    install -Dm0755 $src/niri/start-cosmic-ext-niri $out/bin/start-cosmic-ext-niri
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    substituteInPlace $out/share/wayland-sessions/cosmic-ext-niri.desktop \
+    --replace-fail "/usr/local/bin/start-cosmic-ext-niri" "$out/bin/start-cosmic-ext-niri"
+
+    substituteInPlace $out/bin/start-cosmic-ext-niri \
+    --replace-fail "systemctl" "${systemd}/bin/systemctl" \
+    --replace-fail "exec bash" "exec ${lib.getExe bash}" \
+    --replace-fail "/usr/bin/dbus-run-session" "${dbus}/bin/dbus-run-session" \
+    --replace-fail "/usr/bin/cosmic-session niri" "${lib.getExe cosmic-session} ${lib.getExe niri}"
+  '';
+
+  passthru = {
+    providedSessions = [ "cosmic-ext-niri" ];
+
+    updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+  };
+
+  meta = {
+    mainProgram = "cosmic-ext-extra-sessions";
+    description = "Inofficial session variants for cosmic-epoch";
+    homepage = "https://github.com/Drakulix/cosmic-ext-extra-sessions";
+    license = lib.licenses.gpl3;
+    maintainers = [ lib.teams.cosmic ];
+  };
+})
