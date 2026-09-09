From: =?utf-8?q?Kalle_Ahlstr=C3=B6m?= <kalle.ahlstrom@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linux-entra-sso: init at 1.10.2
Date: Wed, 09 Sep 2026 16:28:52 +0000
Message-ID: <561656.patch.8bc26358e39c@nixpkgs.nixlore.dev>
In-Reply-To: <561656@nixpkgs.nixlore.dev>
References: <561656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561656/commits/8bc26358e39ce6513c909e1428a49dd74bc7199f
X-GitHub-Login: kahlstrm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/li/linux-entra-sso/README.md   | 80 +++++++++++++++++++++
 pkgs/by-name/li/linux-entra-sso/package.nix | 80 +++++++++++++++++++++
 2 files changed, 160 insertions(+)
 create mode 100644 pkgs/by-name/li/linux-entra-sso/README.md
 create mode 100644 pkgs/by-name/li/linux-entra-sso/package.nix

diff --git a/pkgs/by-name/li/linux-entra-sso/README.md b/pkgs/by-name/li/linux-entra-sso/README.md
new file mode 100644
index 000000000000..ced2cac666fa
--- /dev/null
+++ b/pkgs/by-name/li/linux-entra-sso/README.md
@@ -0,0 +1,80 @@
+# Linux Entra SSO
+
+`linux-entra-sso` provides a native messaging host that connects browser extensions
+to a local Microsoft Identity Broker over the user's D-Bus session. It requires a
+working broker and an enrolled account; installing this package does not enroll
+the device in Intune.
+
+On NixOS, enable [`services.intune.enable`](https://search.nixos.org/options?channel=unstable&show=services.intune.enable&query=services.intune)
+to install the broker and Intune Portal. The current Intune module installs the
+units but does not enable the daemon socket or agent timer. Enable them with:
+
+```nix
+{
+  systemd.sockets.intune-daemon.wantedBy = [ "sockets.target" ];
+  systemd.user.timers.intune-agent.wantedBy = [ "graphical-session.target" ];
+}
+```
+
+The desktop session also needs a Secret Service keyring. NixOS enables GNOME
+Keyring by default with GNOME; other desktop setups may need explicit
+configuration. Complete enrollment and sign in through `intune-portal` before
+setting up the browser extension. These prerequisites are separate from the
+SSO host package.
+
+The browser extension must be installed separately. Use the signed Firefox
+extension from the [upstream releases](https://github.com/siemens/linux-entra-sso/releases)
+or the [Chrome Web Store extension](https://chromewebstore.google.com/detail/linux-entrasso/jlnfnnolkbjieggibinobhkjdfbpcohn).
+
+## Firefox on NixOS
+
+Register the native messaging host with the NixOS Firefox module:
+
+```nix
+{ pkgs, ... }:
+{
+  programs.firefox = {
+    enable = true;
+    nativeMessagingHosts.packages = [ pkgs.linux-entra-sso ];
+  };
+}
+```
+
+## Chrome, Chromium, Brave, and Vivaldi on NixOS
+
+Install the Chrome Web Store extension and register the native host for each
+browser you use:
+
+```nix
+{ pkgs, ... }:
+{
+  environment.etc."opt/chrome/native-messaging-hosts/linux_entra_sso.json".source =
+    "${pkgs.linux-entra-sso}/etc/opt/chrome/native-messaging-hosts/linux_entra_sso.json";
+
+  environment.etc."chromium/native-messaging-hosts/linux_entra_sso.json".source =
+    "${pkgs.linux-entra-sso}/etc/chromium/native-messaging-hosts/linux_entra_sso.json";
+
+  environment.etc."opt/brave/native-messaging-hosts/linux_entra_sso.json".source =
+    "${pkgs.linux-entra-sso}/etc/opt/chrome/native-messaging-hosts/linux_entra_sso.json";
+
+  environment.etc."opt/vivaldi/native-messaging-hosts/linux_entra_sso.json".source =
+    "${pkgs.linux-entra-sso}/etc/opt/chrome/native-messaging-hosts/linux_entra_sso.json";
+}
+```
+
+Installing the package through `environment.systemPackages` alone does not
+register these manifests. These paths follow the NixOS Browserpass module and
+apply to native browser packages, not Flatpak installations.
+
+## Verification
+
+Restart the browser, select your account in the extension, and try a fresh work
+sign-in. Grant access to `https://login.microsoftonline.com` if prompted.
+
+To check broker connectivity, run as the enrolled user in their desktop session:
+
+```ShellSession
+$ nix shell nixpkgs#linux-entra-sso --command linux-entra-sso --interactive getAccounts
+```
+
+See the [upstream documentation](https://github.com/siemens/linux-entra-sso) for troubleshooting.
diff --git a/pkgs/by-name/li/linux-entra-sso/package.nix b/pkgs/by-name/li/linux-entra-sso/package.nix
new file mode 100644
index 000000000000..b4c5432d098e
--- /dev/null
+++ b/pkgs/by-name/li/linux-entra-sso/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  jq,
+  nix-update-script,
+}:
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "linux-entra-sso";
+  version = "1.10.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  pyproject = false;
+
+  dependencies = with python3Packages; [
+    pygobject3
+    pydbus
+  ];
+
+  src = fetchFromGitHub {
+    owner = "siemens";
+    repo = "linux-entra-sso";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-JOqJorjcgPJiFIwzQXBPhcotrJY7KBHRzL3W4qtBVW8=";
+  };
+
+  dontBuild = true;
+  makeFlags = [
+    "RELEASE_TAG=v${finalAttrs.version}"
+    "prefix=$(out)"
+    "python3_bin=${python3Packages.python.interpreter}"
+    "firefox_nm_dir=$(out)/lib/mozilla/native-messaging-hosts"
+    "chrome_nm_dir=$(out)/etc/opt/chrome/native-messaging-hosts"
+    "chromium_nm_dir=$(out)/etc/chromium/native-messaging-hosts"
+    "chrome_ext_dir=$(out)/share/google-chrome/extensions"
+  ];
+
+  postInstall = ''
+    mkdir -p "$out/bin"
+    mv "$out/libexec/linux-entra-sso/linux-entra-sso.py" "$out/bin/linux-entra-sso"
+    rmdir "$out/libexec/linux-entra-sso" "$out/libexec"
+    substituteInPlace \
+      "$out/lib/mozilla/native-messaging-hosts/linux_entra_sso.json" \
+      "$out/etc/opt/chrome/native-messaging-hosts/linux_entra_sso.json" \
+      "$out/etc/chromium/native-messaging-hosts/linux_entra_sso.json" \
+      --replace-fail "$out/libexec/linux-entra-sso/linux-entra-sso.py" "$out/bin/linux-entra-sso"
+  '';
+
+  nativeInstallCheckInputs = [ jq ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+    env -i "$out/bin/linux-entra-sso" --interactive --help > /dev/null
+    for manifest in \
+      "$out/lib/mozilla/native-messaging-hosts/linux_entra_sso.json" \
+      "$out/etc/opt/chrome/native-messaging-hosts/linux_entra_sso.json" \
+      "$out/etc/chromium/native-messaging-hosts/linux_entra_sso.json"; do
+      host=$(jq -er '.path' "$manifest")
+      test "$host" = "$out/bin/linux-entra-sso"
+      env -i "$host" --interactive --help > /dev/null
+      jq -e '.name == "linux_entra_sso" and .type == "stdio"' "$manifest" > /dev/null
+    done
+    jq -e '.allowed_extensions == ["linux-entra-sso@example.com", "@linux-entra-sso.tb"]' \
+      "$out/lib/mozilla/native-messaging-hosts/linux_entra_sso.json" > /dev/null
+    jq -e '.allowed_origins == ["chrome-extension://jlnfnnolkbjieggibinobhkjdfbpcohn/"]' \
+      "$out/etc/opt/chrome/native-messaging-hosts/linux_entra_sso.json" > /dev/null
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Browser native messaging host for Microsoft Entra ID SSO";
+    homepage = "https://github.com/siemens/linux-entra-sso";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ kahlstrm ];
+    platforms = lib.platforms.linux;
+    mainProgram = "linux-entra-sso";
+  };
+})
