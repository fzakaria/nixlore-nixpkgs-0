From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] moodle: move to by-name
Date: Sun, 20 Sep 2026 18:10:56 +0000
Message-ID: <565300.patch.afe0136ece16@nixpkgs.nixlore.dev>
In-Reply-To: <565300@nixpkgs.nixlore.dev>
References: <565300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565300/commits/afe0136ece161fe1f85da11db82e1ccd4a06e5e4
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/mo/moodle/package.nix       | 146 +++++++++++++++++++++++
 pkgs/servers/web-apps/moodle/default.nix | 146 -----------------------
 pkgs/top-level/all-packages.nix          |   2 -
 3 files changed, 146 insertions(+), 148 deletions(-)
 create mode 100644 pkgs/by-name/mo/moodle/package.nix
 delete mode 100644 pkgs/servers/web-apps/moodle/default.nix

diff --git a/pkgs/by-name/mo/moodle/package.nix b/pkgs/by-name/mo/moodle/package.nix
new file mode 100644
index 000000000000..15ea3fc38f93
--- /dev/null
+++ b/pkgs/by-name/mo/moodle/package.nix
@@ -0,0 +1,146 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  writeText,
+  plugins ? [ ],
+  nixosTests,
+}:
+
+let
+  version = "5.1.3";
+
+  versionParts = lib.take 2 (lib.splitVersion version);
+  # 4.2 -> 402, 3.11 -> 311
+  stableVersion = lib.removePrefix "0" (
+    lib.concatMapStrings (
+      p:
+      if (lib.toInt p) < 10 then
+        (lib.concatStrings [
+          "0"
+          p
+        ])
+      else
+        p
+    ) versionParts
+  );
+
+  # Reference: https://docs.moodle.org/dev/Plugin_types
+  pluginDirs = {
+    mod = "mod";
+    antivirus = "lib/antivirus";
+    assignsubmission = "mod/assign/submission";
+    assignfeedback = "mod/assign/feedback";
+    booktool = "mod/book/tool";
+    customfield = "customfield/field";
+    datafield = "mod/data/field";
+    datapreset = "mod/data/preset";
+    ltisource = "mod/lti/source";
+    fileconverter = "files/converter";
+    ltiservice = "mod/lti/service";
+    mlbackend = "lib/mlbackend";
+    forumreport = "mod/forum/report";
+    quiz = "mod/quiz/report";
+    quizaccess = "mod/quiz/accessrule";
+    scormreport = "mod/scorm/report";
+    workshopform = "mod/workshop/form";
+    workshopallocation = "mod/workshop/allocation";
+    workshopeval = "mod/workshop/eval";
+    block = "blocks";
+    qtype = "question/type";
+    qbehaviour = "question/behaviour";
+    qformat = "question/format";
+    filter = "filter";
+    editor = "lib/editor";
+    atto = "lib/editor/atto/plugins";
+    tinymce = "lib/editor/tinymce/plugins";
+    enrol = "enrol";
+    auth = "auth";
+    tool = "admin/tool";
+    logstore = "admin/tool/log/store";
+    availability = "availability/condition";
+    calendartype = "calendar/type";
+    message = "message/output";
+    format = "course/format";
+    dataformat = "dataformat";
+    profilefield = "user/profile/field";
+    report = "report";
+    # coursereport = "course/report"; # Moved to /report
+    gradeexport = "grade/export";
+    gradeimport = "grade/import";
+    gradereport = "grade/report";
+    gradingform = "grade/grading/form";
+    mnetservice = "mnet/service";
+    webservice = "webservice";
+    repository = "repository";
+    portfolio = "portfolio";
+    search = "search/engine";
+    media = "media/player";
+    plagiarism = "plagiarism";
+    cachestore = "cache/stores";
+    cachelock = "cache/locks";
+    theme = "theme";
+    local = "local";
+    # assignment = "mod/assignment/type"; # Deprecated
+    # report = "admin/report"; # Moved to /report
+    contenttype = "contentbank/contenttype";
+    h5plib = "h5p/h5plib";
+    qbank = "question/bank";
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "moodle";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
+    hash = "sha256-7N2aPfPdZu4WXmZeetup7hL/8XdCcH+5NwTdHxvG0qk=";
+  };
+
+  phpConfig = writeText "config.php" ''
+    <?php
+      return require(getenv('MOODLE_CONFIG'));
+    ?>
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/moodle
+    cp -r . $out/share/moodle
+    cp ${phpConfig} $out/share/moodle/config.php
+
+    ${lib.concatStringsSep "\n" (
+      map (
+        p:
+        let
+          dir =
+            if (lib.hasAttr p.pluginType pluginDirs) then
+              pluginDirs.${p.pluginType}
+            else
+              throw "unknown moodle plugin type";
+          # we have to copy it, because the plugins have refrences to .. inside
+        in
+        ''
+          mkdir -p $out/share/moodle/${dir}/${p.name}
+          cp -r ${p}/* $out/share/moodle/${dir}/${p.name}/
+        ''
+      ) plugins
+    )}
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) moodle;
+  };
+
+  meta = {
+    description = "Free and open-source learning management system (LMS) written in PHP";
+    license = lib.licenses.gpl3Plus;
+    homepage = "https://moodle.org/";
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/servers/web-apps/moodle/default.nix b/pkgs/servers/web-apps/moodle/default.nix
deleted file mode 100644
index 15ea3fc38f93..000000000000
--- a/pkgs/servers/web-apps/moodle/default.nix
+++ /dev/null
@@ -1,146 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  writeText,
-  plugins ? [ ],
-  nixosTests,
-}:
-
-let
-  version = "5.1.3";
-
-  versionParts = lib.take 2 (lib.splitVersion version);
-  # 4.2 -> 402, 3.11 -> 311
-  stableVersion = lib.removePrefix "0" (
-    lib.concatMapStrings (
-      p:
-      if (lib.toInt p) < 10 then
-        (lib.concatStrings [
-          "0"
-          p
-        ])
-      else
-        p
-    ) versionParts
-  );
-
-  # Reference: https://docs.moodle.org/dev/Plugin_types
-  pluginDirs = {
-    mod = "mod";
-    antivirus = "lib/antivirus";
-    assignsubmission = "mod/assign/submission";
-    assignfeedback = "mod/assign/feedback";
-    booktool = "mod/book/tool";
-    customfield = "customfield/field";
-    datafield = "mod/data/field";
-    datapreset = "mod/data/preset";
-    ltisource = "mod/lti/source";
-    fileconverter = "files/converter";
-    ltiservice = "mod/lti/service";
-    mlbackend = "lib/mlbackend";
-    forumreport = "mod/forum/report";
-    quiz = "mod/quiz/report";
-    quizaccess = "mod/quiz/accessrule";
-    scormreport = "mod/scorm/report";
-    workshopform = "mod/workshop/form";
-    workshopallocation = "mod/workshop/allocation";
-    workshopeval = "mod/workshop/eval";
-    block = "blocks";
-    qtype = "question/type";
-    qbehaviour = "question/behaviour";
-    qformat = "question/format";
-    filter = "filter";
-    editor = "lib/editor";
-    atto = "lib/editor/atto/plugins";
-    tinymce = "lib/editor/tinymce/plugins";
-    enrol = "enrol";
-    auth = "auth";
-    tool = "admin/tool";
-    logstore = "admin/tool/log/store";
-    availability = "availability/condition";
-    calendartype = "calendar/type";
-    message = "message/output";
-    format = "course/format";
-    dataformat = "dataformat";
-    profilefield = "user/profile/field";
-    report = "report";
-    # coursereport = "course/report"; # Moved to /report
-    gradeexport = "grade/export";
-    gradeimport = "grade/import";
-    gradereport = "grade/report";
-    gradingform = "grade/grading/form";
-    mnetservice = "mnet/service";
-    webservice = "webservice";
-    repository = "repository";
-    portfolio = "portfolio";
-    search = "search/engine";
-    media = "media/player";
-    plagiarism = "plagiarism";
-    cachestore = "cache/stores";
-    cachelock = "cache/locks";
-    theme = "theme";
-    local = "local";
-    # assignment = "mod/assignment/type"; # Deprecated
-    # report = "admin/report"; # Moved to /report
-    contenttype = "contentbank/contenttype";
-    h5plib = "h5p/h5plib";
-    qbank = "question/bank";
-  };
-
-in
-stdenv.mkDerivation rec {
-  pname = "moodle";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://download.moodle.org/download.php/direct/stable${stableVersion}/${pname}-${version}.tgz";
-    hash = "sha256-7N2aPfPdZu4WXmZeetup7hL/8XdCcH+5NwTdHxvG0qk=";
-  };
-
-  phpConfig = writeText "config.php" ''
-    <?php
-      return require(getenv('MOODLE_CONFIG'));
-    ?>
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/moodle
-    cp -r . $out/share/moodle
-    cp ${phpConfig} $out/share/moodle/config.php
-
-    ${lib.concatStringsSep "\n" (
-      map (
-        p:
-        let
-          dir =
-            if (lib.hasAttr p.pluginType pluginDirs) then
-              pluginDirs.${p.pluginType}
-            else
-              throw "unknown moodle plugin type";
-          # we have to copy it, because the plugins have refrences to .. inside
-        in
-        ''
-          mkdir -p $out/share/moodle/${dir}/${p.name}
-          cp -r ${p}/* $out/share/moodle/${dir}/${p.name}/
-        ''
-      ) plugins
-    )}
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) moodle;
-  };
-
-  meta = {
-    description = "Free and open-source learning management system (LMS) written in PHP";
-    license = lib.licenses.gpl3Plus;
-    homepage = "https://moodle.org/";
-    maintainers = [ ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 216e3bef6dea..2d9da0f3e86d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7253,8 +7253,6 @@ with pkgs;
     ];
   };
 
-  moodle = callPackage ../servers/web-apps/moodle { };
-
   moodle-utils = callPackage ../servers/web-apps/moodle/moodle-utils.nix { };
 
   napalm =
