From: "david" <davidmrpr@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clockenstein: init at 2.0.2
Date: Wed, 28 Oct 2026 11:56:01 +0000
Message-ID: <580024.patch.4a9183697b59@nixpkgs.nixlore.dev>
In-Reply-To: <580024@nixpkgs.nixlore.dev>
References: <580024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580024/commits/4a9183697b592b0b7d7ddcf65c2516d783b756e5
X-GitHub-Login: 0david0mp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clockenstein/package.nix | 109 +++++++++++++++++++++++
 1 file changed, 109 insertions(+)
 create mode 100644 pkgs/by-name/cl/clockenstein/package.nix

diff --git a/pkgs/by-name/cl/clockenstein/package.nix b/pkgs/by-name/cl/clockenstein/package.nix
new file mode 100644
index 000000000000..85cd9500732c
--- /dev/null
+++ b/pkgs/by-name/cl/clockenstein/package.nix
@@ -0,0 +1,109 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gettext,
+  glib,
+  glib-networking,
+  gobject-introspection,
+  gsound,
+  gtk3,
+  libsecret,
+  meson,
+  ninja,
+  pango,
+  python3,
+  python3Packages,
+  tzdata,
+  wrapGAppsHook3,
+  xapp,
+  xapp-symbolic-icons,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    ps: with ps; [
+      babel
+      caldav
+      google-api-python-client
+      google-auth-httplib2
+      google-auth-oauthlib
+      httplib2
+      icalendar
+      pycairo
+      pycurl
+      pygobject3
+      python-xapp
+      requests
+      rich
+      setproctitle
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "clockenstein";
+  version = "2.0.2";
+
+  src = fetchFromGitHub {
+    owner = "xapp-project";
+    repo = "clockenstein";
+    tag = finalAttrs.version;
+    hash = "sha256-BFwjtPjBNa8x/cY7w2qyw4G4PstjThx3gHHhyBC2vEI=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    gettext
+    glib
+    gobject-introspection
+    gtk3
+    meson
+    ninja
+    python3
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    glib
+    glib-networking
+    gsound
+    gtk3
+    libsecret
+    pango
+    pythonEnv
+    xapp
+  ];
+
+  postPatch = ''
+    substituteInPlace tests/test_store.py --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+    substituteInPlace meson.build --replace-fail "/usr/bin/python3" "python3"
+    substituteInPlace data/*.in --replace-quiet "exec /usr/bin/python3" "exec ${pythonEnv.interpreter}"
+    substituteInPlace data/clockenstein-{daemon,notification-agent}.desktop.in --replace-fail "/usr/bin/systemctl" "systemctl"
+  '';
+
+  doCheck = true;
+
+  preCheck = ''
+    export PYTHONPATH="${pythonEnv}/${pythonEnv.sitePackages}:$PYTHONPATH"
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "$out/bin"
+      --prefix PYTHONPATH : "${pythonEnv}/${pythonEnv.sitePackages}:$out/${pythonEnv.sitePackages}"
+      --prefix XDG_DATA_DIRS : "${lib.makeSearchPath "share" [ xapp-symbolic-icons ]}"
+    )
+  '';
+
+  meta = {
+    description = "Calendar application for Linux Desktops";
+    homepage = "https://xapp-project.org/clockenstein.html";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers._0david0mp ];
+    teams = [ lib.teams.cinnamon ];
+    mainProgram = "clockenstein-calendar";
+    platforms = lib.platforms.linux;
+  };
+})
