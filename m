From: "Mio" <mio@mio19.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bambu-studio-open: init
Date: Wed, 08 Jul 2026 23:42:55 +0000
Message-ID: <539750.patch.415580d972bf@nixpkgs.nixlore.dev>
In-Reply-To: <539750@nixpkgs.nixlore.dev>
References: <539750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539750/commits/415580d972bf2f33b0c96d48c9820076eab7c71e
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: antigravity-cli , Gemini 3.1 Pro (Low)
Co-authored-by: Cursor <cursoragent@cursor.com>
---
 pkgs/by-name/ba/bambu-studio-open/obn.patch   | 73 +++++++++++++++++++
 pkgs/by-name/ba/bambu-studio-open/package.nix | 47 ++++++++++++
 .../ba/bambu-studio-open/skip-privacy.patch   | 12 +++
 3 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/ba/bambu-studio-open/obn.patch
 create mode 100644 pkgs/by-name/ba/bambu-studio-open/package.nix
 create mode 100644 pkgs/by-name/ba/bambu-studio-open/skip-privacy.patch

diff --git a/pkgs/by-name/ba/bambu-studio-open/obn.patch b/pkgs/by-name/ba/bambu-studio-open/obn.patch
new file mode 100644
index 000000000000..22ac97c45cfc
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio-open/obn.patch
@@ -0,0 +1,73 @@
+--- a/src/slic3r/GUI/WebGuideDialog.cpp
++++ b/src/slic3r/GUI/WebGuideDialog.cpp
+@@ -1303,7 +1303,7 @@
+         m_Region = wxGetApp().app_config->get("region");
+         m_ProfileJson["region"] = m_Region;
+ 
+-        m_ProfileJson["network_plugin_install"] = wxGetApp().app_config->get("app","installed_networking");
+-        m_ProfileJson["network_plugin_compability"] = wxGetApp().is_compatibility_version() ? "1" : "0";
+-        network_plugin_ready = wxGetApp().is_compatibility_version();
++        m_ProfileJson["network_plugin_install"] = "1";
++        m_ProfileJson["network_plugin_compability"] = "1";
++        network_plugin_ready = true;
+     }
+--- a/src/slic3r/Utils/NetworkAgent.cpp
++++ b/src/slic3r/Utils/NetworkAgent.cpp
+@@ -238,27 +238,27 @@
+             networking_module = LoadLibrary(lib_wstr);
+     }
+ #else
+     #if defined(__WXMAC__)
+-    library = plugin_folder.string() + "/" + std::string("lib") + std::string(BAMBU_NETWORK_LIBRARY) + ".dylib";
++    library = "@obn_plugin_path@";
+     #else
+-    library = plugin_folder.string() + "/" + std::string("lib") + std::string(BAMBU_NETWORK_LIBRARY) + ".so";
++    library = "@obn_plugin_path@";
+     #endif
+     BOOST_LOG_TRIVIAL(info) << __FUNCTION__ << boost::format(", line %1%, loading network module, using_backup %2%\n")%__LINE__ %using_backup;
+-    module_cert_summary = SummarizeModule(library);
+-    if (self_cert_summary) {
++    //module_cert_summary = SummarizeModule(library);
++    if (false) {
+         module_cert_summary = SummarizeModule(library);
+         if (module_cert_summary) {
+             if (IsSamePublisher(*self_cert_summary, *module_cert_summary))
+                 networking_module = dlopen(library.c_str(), RTLD_LAZY);
+             else
+                 BOOST_LOG_TRIVIAL(info) << "module is from another publisher:" << module_cert_summary->as_print();
+         }
+         else
+             BOOST_LOG_TRIVIAL(info) << "module_cert is null";
+     }
+     else
+         networking_module = dlopen( library.c_str(), RTLD_LAZY);
+     if (!networking_module) {
+         char* dll_error = dlerror();
+         std::string err       = dll_error ? std::string(dll_error) : std::string("(null)");
+         BOOST_LOG_TRIVIAL(warning) << __FUNCTION__ << boost::format(", error, dlerror is %1%") % err;
+@@ -542,11 +542,11 @@
+         source_module = LoadLibrary(lib_wstr);
+     }
+ #else
+ #if defined(__WXMAC__)
+-    library = plugin_folder.string() + "/" + std::string("lib") + std::string(BAMBU_SOURCE_LIBRARY) + ".dylib";
++    library = "@obn_bambu_source_path@";
+ #else
+-    library = plugin_folder.string() + "/" + std::string("lib") + std::string(BAMBU_SOURCE_LIBRARY) + ".so";
++    library = "@obn_bambu_source_path@";
+ #endif
+     source_module = dlopen( library.c_str(), RTLD_LAZY);
+     /*if (!source_module) {
+ #if defined(__WXMAC__)
+diff -urN a/resources/web/guide/5/5.js b/resources/web/guide/5/5.js
+--- a/resources/web/guide/5/5.js	2026-07-09 08:36:44.901436793 +1000
++++ b/resources/web/guide/5/5.js	2026-07-09 08:36:44.905436784 +1000
+@@ -1,7 +1,7 @@
+ 
+ function OnInit()
+ {
+-	TranslatePage();
++	FinishGuide(); return;
+ 	
+ 	SendInstallPluginCheck();
+ }
diff --git a/pkgs/by-name/ba/bambu-studio-open/package.nix b/pkgs/by-name/ba/bambu-studio-open/package.nix
new file mode 100644
index 000000000000..b80dbea20bca
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio-open/package.nix
@@ -0,0 +1,47 @@
+{
+  bambu-studio,
+  open-bamboo-networking,
+  lib,
+}:
+
+let
+  bambuStudioVersion = bambu-studio.version;
+  obnVersion =
+    let
+      parts = lib.splitString "." bambuStudioVersion;
+      prefix = lib.concatStringsSep "." (lib.take 3 parts);
+    in
+    "${prefix}.99";
+
+  obn = open-bamboo-networking.override {
+    pluginVersion = obnVersion;
+    client = "bambu_studio";
+  };
+in
+bambu-studio.overrideAttrs (oldAttrs: {
+  pname = "bambu-studio-open";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs =
+    (oldAttrs.nativeBuildInputs or [ ])
+    ++ (lib.filter (p: (p.pname or p.name or "") == "wxwidgets") oldAttrs.buildInputs);
+
+  patches = (oldAttrs.patches or [ ]) ++ [
+    ./obn.patch
+    ./skip-privacy.patch
+  ];
+
+  postPatch = (oldAttrs.postPatch or "") + ''
+    substituteInPlace src/slic3r/Utils/NetworkAgent.cpp \
+      --replace-fail "@obn_plugin_path@" "${obn}/plugins/libbambu_networking.so" \
+      --replace-fail "@obn_bambu_source_path@" "${obn}/plugins/libBambuSource.so"
+  '';
+
+  meta = oldAttrs.meta // {
+    description = "Bambu Studio with open-bamboo-networking (FOSS networking plugin)";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ mio ];
+  };
+})
diff --git a/pkgs/by-name/ba/bambu-studio-open/skip-privacy.patch b/pkgs/by-name/ba/bambu-studio-open/skip-privacy.patch
new file mode 100644
index 000000000000..28a3c6dd58a4
--- /dev/null
+++ b/pkgs/by-name/ba/bambu-studio-open/skip-privacy.patch
@@ -0,0 +1,12 @@
+diff -urN a/resources/web/guide/3/3.js b/resources/web/guide/3/3.js
+--- a/resources/web/guide/3/3.js	2026-07-09 08:36:44.900436795 +1000
++++ b/resources/web/guide/3/3.js	2026-07-09 08:36:44.904436786 +1000
+@@ -3,7 +3,7 @@
+ 
+ function OnInit()
+ {
+-	TranslatePage();
++	GotoSkipPage(); return;
+ 	BindUxProgramPopup();
+ 	
+ 	//SendPrivacySelect();
