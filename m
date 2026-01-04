From: "JollyDevelopment" <jolly.development@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kapowarr: init at 1.2.0-unstable-2026-01-04
Date: Sun, 04 Jan 2026 20:33:19 +0000
Message-ID: <476941.patch.8037cbed90b7@nixpkgs.nixlore.dev>
In-Reply-To: <476941@nixpkgs.nixlore.dev>
References: <476941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476941/commits/8037cbed90b7c04961c85ce57498a0f28143ec02
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/misc/servarr/kapowarr.nix        | 151 ++++++++++++++++++
 pkgs/by-name/ka/kapowarr/package.nix          |  72 +++++++++
 .../python-modules/bencoding/default.nix      |  34 ++++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 259 insertions(+)
 create mode 100644 nixos/modules/services/misc/servarr/kapowarr.nix
 create mode 100644 pkgs/by-name/ka/kapowarr/package.nix
 create mode 100644 pkgs/development/python-modules/bencoding/default.nix

diff --git a/nixos/modules/services/misc/servarr/kapowarr.nix b/nixos/modules/services/misc/servarr/kapowarr.nix
new file mode 100644
index 000000000000..ec39c8aaca27
--- /dev/null
+++ b/nixos/modules/services/misc/servarr/kapowarr.nix
@@ -0,0 +1,151 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+with lib;
+
+let
+  cfg = config.services.kapowarr;
+in
+{
+  options = {
+    services.kapowarr = {
+      enable = mkEnableOption "Kapowarr is a software to build and manage a comic book library, fitting in the *arr suite of software.";
+
+      package = mkPackageOption pkgs "kapowarr" { };
+
+      host = mkOption {
+        description = ''
+          The host Kapowarr WebUI will listen on.
+        '';
+        default = "0.0.0.0";
+        type = types.str;
+      };
+
+      port = mkOption {
+        description = ''
+          The TCP port Kapowarr WebUI will listen on.
+        '';
+        default = "5656";
+        type = types.str;
+      };
+
+      databaseDir = mkOption {
+        description = ''
+          The folder in which the database will be stored or in which a database is for Kapowarr to use
+        '';
+        default = "/var/lib/kapowarr";
+        example = "/home/myuser/.local/share/kapowarr";
+        type = types.str;
+      };
+
+      tempdownloadDir = mkOption {
+        description = ''
+          The folder that direct downloads temporarily get downloaded to before being moved to the correct location
+        '';
+        default = "/var/lib/kapowarr/temp_downloads";
+        example = "/home/myuser/.local/share/kapowarr/temp_downloads";
+        type = types.str;
+      };
+
+      logDir = mkOption {
+        description = ''
+          The folder in which the logs from Kapowarr will be stored
+        '';
+        default = "/var/lib/kapowarr/logs";
+        example = "/home/myuser/.local/share/kapowarr/logs";
+        type = types.str;
+      };
+
+      logName = mkOption {
+        description = ''
+          The filename of the file in which the logs from Kapowarr will be stored
+        '';
+        default = "Kapowarr.log";
+        example = "my_kapowarr_logs.log";
+        type = types.str;
+      };
+
+      baseUrl = mkOption {
+        description = ''
+          For reverse proxy support, makes kapower listen on http://host:port/baseurl.
+        '';
+        default = "";
+        example = "kapowarr becomes http://0.0.0.0:5656/kapowarr";
+        type = types.str;
+      };
+
+      user = mkOption {
+        description = "User account under which Kapowarr runs.";
+        default = "kapowarr";
+        type = types.str;
+      };
+
+      group = mkOption {
+        description = "Group under which Kapowarr runs.";
+        default = "kapowarr";
+        type = types.str;
+      };
+
+      openFirewall = mkOption {
+        description = "Open port in the firewall for the Kapowarr web interface.";
+        default = false;
+        type = types.bool;
+      };
+
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.services.kapowarr = {
+      description = "Kapowarr, a software to build and manage a comic book library";
+
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      preStart = mkIf (cfg.databaseDir == "/var/lib/kapowarr") ''
+        # make the default folders
+        mkdir -p ${cfg.databaseDir}
+        mkdir -p ${cfg.tempdownloadDir}
+        mkdir -p ${cfg.logDir}
+        # set the owner:group for them
+        chown -R ${cfg.user}:${cfg.group} ${cfg.databaseDir}
+        chown -R ${cfg.user}:${cfg.group} ${cfg.tempdownloadDir}
+        chown -R ${cfg.user}:${cfg.group} ${cfg.logDir}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        StateDirectory = mkIf (cfg.databaseDir == "/var/lib/kapowarr") "kapowarr";
+        WorkingDirectory = cfg.databaseDir;
+        ReadWritePaths = cfg.databaseDir;
+        ExecStart = "${cfg.package}/bin/kapowarr -o ${cfg.host} -p ${cfg.port} -d ${cfg.databaseDir} -l ${cfg.logDir} -f ${cfg.logName} -t ${cfg.tempdownloadDir}";
+        Restart = "on-failure";
+      };
+    };
+
+    users.users = mkIf (cfg.user == "kapowarr") {
+      kapowarr = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.databaseDir;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "kapowarr") {
+      kapowarr = { };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = with maintainers; [ JollyDevelopment ];
+}
diff --git a/pkgs/by-name/ka/kapowarr/package.nix b/pkgs/by-name/ka/kapowarr/package.nix
new file mode 100644
index 000000000000..91dd01d52790
--- /dev/null
+++ b/pkgs/by-name/ka/kapowarr/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python3,
+  python3Packages,
+  fetchFromGitHub,
+  makeWrapper,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "kapowarr";
+  version = "1.2.0-unstable-2026-01-04";
+  format = "other";
+
+  src = fetchFromGitHub {
+    owner = "Casvt";
+    repo = "Kapowarr";
+    rev = "ad0c8f915d451d662a1577a3a9ad3047d6ec6094";
+    hash = "sha256-eZZ8dkza+QqulybtuZithJgRAPoyEuU9cWcUOnaA7/0=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    typing-extensions
+    requests
+    beautifulsoup4
+    flask
+    waitress
+    cryptography
+    bencoding
+    aiohttp
+    flask-socketio
+    websocket-client
+  ];
+
+  # Since there's no setup.py, we need to manually install the package
+  installPhase = ''
+    runHook preInstall
+
+    # Install the package structure
+    mkdir -p $out/${python3.sitePackages}
+    cp -r backend $out/${python3.sitePackages}/
+    cp -r frontend $out/${python3.sitePackages}/
+
+    # the program checks its own pyproject.toml when running
+    # so make sure there is a copy it can find
+    cp pyproject.toml $out/${python3.sitePackages}
+
+    # Install the main script
+    mkdir -p $out/bin
+    cp ${src}/Kapowarr.py $out/bin/kapowarr
+    chmod +x $out/bin/kapowarr
+
+    # Make sure the script can find the modules
+    wrapProgram $out/bin/kapowarr \
+      --set PYTHONPATH "$out/${python3.sitePackages}:$PYTHONPATH"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Kapowarr is a software to build and manage a comic book library, fitting in the *arr suite of software.";
+    homepage = "https://casvt.github.io/Kapowarr/";
+    license = licenses.gpl3Only;
+    maintainers = [
+      maintainers.JollyDevelopment
+    ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/python-modules/bencoding/default.nix b/pkgs/development/python-modules/bencoding/default.nix
new file mode 100644
index 000000000000..99b58b5543c8
--- /dev/null
+++ b/pkgs/development/python-modules/bencoding/default.nix
@@ -0,0 +1,34 @@
+{
+  buildPythonPackage,
+  fetchPypi,
+  lib,
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "bencoding";
+  version = "0.2.6";
+  format = "wheel";
+
+  src = fetchPypi rec {
+    inherit pname version format;
+    dist = python;
+    python = "py3";
+    sha256 = "sha256-7Kt39jmkuxln1fLDAs8EjqjoTZzk8zAGcYb5zBUYj/E=";
+  };
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Bencoding is a Bcode library for Python3.";
+    homepage = "https://github.com/dust8/bencoding";
+    license = with lib; [
+      licenses.mit
+    ];
+    maintainers = [
+      lib.maintainers.JollyDevelopment
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9f0fc43bfae..fa58b2f369d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1928,6 +1928,8 @@ self: super: with self; {
     bencodetools = pkgs.bencodetools;
   };
 
+  bencoding = callPackage ../development/python-modules/bencoding { };
+
   beniget = callPackage ../development/python-modules/beniget { };
 
   benqprojector = callPackage ../development/python-modules/benqprojector { };
