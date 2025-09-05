From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] nixos/gunicorn: add module
Date: Fri, 05 Sep 2025 20:17:27 +0000
Message-ID: <440513.patch.f1165e3bd642@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513/commits/f1165e3bd642d189cedff43ba97931800489f419
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-servers/gunicorn/default.nix | 115 +++++++++++++++++
 .../web-servers/gunicorn/instance-options.nix | 119 ++++++++++++++++++
 3 files changed, 235 insertions(+)
 create mode 100644 nixos/modules/services/web-servers/gunicorn/default.nix
 create mode 100644 nixos/modules/services/web-servers/gunicorn/instance-options.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 54ebc0b65767..99778c1f4792 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1795,6 +1795,7 @@
   ./services/web-servers/darkhttpd.nix
   ./services/web-servers/fcgiwrap.nix
   ./services/web-servers/garage.nix
+  ./services/web-servers/gunicorn
   ./services/web-servers/h2o/default.nix
   ./services/web-servers/hitch/default.nix
   ./services/web-servers/jboss/default.nix
diff --git a/nixos/modules/services/web-servers/gunicorn/default.nix b/nixos/modules/services/web-servers/gunicorn/default.nix
new file mode 100644
index 000000000000..03c1d950e197
--- /dev/null
+++ b/nixos/modules/services/web-servers/gunicorn/default.nix
@@ -0,0 +1,115 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  instanceOptions = import ./instance-options.nix;
+  cfg = config.services.gunicorn;
+
+  mapToUnits = f: lib.mapAttrs' (_: inst: lib.nameValuePair inst.process.unit (f inst));
+
+  gunicornArgs =
+    inst:
+    lib.cli.toCommandLineShellGNU { } (
+      {
+        bind = if inst.socket.type == "unix" then "unix:${inst.socket.address}" else inst.socket.address;
+      }
+      // inst.process.extraArgs
+    );
+
+  mkPythonEnv =
+    app:
+    app.python.buildEnv.override {
+      extraLibs = with app.python.pkgs; [
+        (toPythonModule app.package)
+        gunicorn
+      ];
+    };
+
+in
+{
+  options.services.gunicorn.instances = lib.mkOption {
+    type = lib.types.attrsOf (lib.types.submodule instanceOptions);
+    default = { };
+    description = ''
+      Configuration for instances of gunicorn.
+      Each instance is isolated in its own systemd service.
+      Corresponding sockets are exposed and managed by systemd.
+    '';
+  };
+
+  config = {
+    assertions = lib.concatLists (
+      lib.mapAttrsToList (name: inst: [
+        {
+          assertion = inst.socket.type == "unix" -> inst.socket.user != null;
+          message = "Socket owner is required for the UNIX socket type.";
+        }
+        {
+          assertion = inst.socket.type == "unix" -> inst.socket.group != null;
+          message = "Socket owner is required for the UNIX socket type.";
+        }
+        {
+          assertion = inst.socket.user != null -> inst.socket.type == "unix";
+          message = "Socket owner can only be set for the UNIX socket type.";
+        }
+        {
+          assertion = inst.socket.group != null -> inst.socket.type == "unix";
+          message = "Socket owner can only be set for the UNIX socket type.";
+        }
+        {
+          assertion = inst.socket.mode != null -> inst.socket.type == "unix";
+          message = "Socket mode can only be set for the UNIX socket type.";
+        }
+      ]) cfg.instances
+    );
+
+    systemd.services = mapToUnits (inst: {
+      after = [ "network.target" ];
+      wantedBy = lib.optional (inst.socket.type != "unix") "multi-user.target";
+
+      # from https://docs.gunicorn.org/en/latest/deploy.html#systemd
+      serviceConfig = {
+        User = inst.process.user;
+        Group = inst.process.group;
+        DynamicUser = true;
+
+        Type = "notify";
+        NotifyAccess = "main";
+        KillMode = "mixed";
+        TimeoutStopSec = 5;
+        PrivateTmp = true;
+
+        ExecReload = ''
+          ${lib.getExe' pkgs.coreutils "kill"} -s HUP $MAINPID
+        '';
+
+        ExecStart = ''
+          ${lib.getExe' (mkPythonEnv inst.app) "gunicorn"} \
+            ${gunicornArgs inst} \
+            ${lib.escapeShellArg inst.app.module}
+        '';
+      };
+    }) cfg.instances;
+
+    systemd.sockets = mapToUnits (
+      inst:
+      lib.mkIf (inst.socket.type == "unix") {
+        wantedBy = [ "sockets.target" ];
+        socketConfig = {
+          ListenStream = inst.socket.address;
+          SocketUser = inst.socket.user;
+          SocketGroup = inst.socket.group;
+          SocketMode = inst.socket.mode;
+        };
+      }
+    ) cfg.instances;
+  };
+
+  meta = {
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+}
diff --git a/nixos/modules/services/web-servers/gunicorn/instance-options.nix b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
new file mode 100644
index 000000000000..eeee45ba6a7a
--- /dev/null
+++ b/nixos/modules/services/web-servers/gunicorn/instance-options.nix
@@ -0,0 +1,119 @@
+{
+  config,
+  lib,
+  ...
+}:
+
+{
+  options = {
+    app.package = lib.mkOption {
+      type = lib.types.package;
+      description = "Package of the WSGI Python application.";
+    };
+
+    app.python = lib.mkOption {
+      type = lib.types.package;
+      default = config.app.package.python;
+      defaultText = lib.literalExpression "config.services.gunicorn.instances.<name>.app.package.python";
+      description = ''
+        Python interpreter package to use.
+        Defaults to the one exposed by the WSGI application package
+        through its `passthru.python` attribute, if it is defined.
+      '';
+    };
+
+    app.module = lib.mkOption {
+      type = lib.types.str;
+      default = config.app.package.wsgiModule;
+      defaultText = lib.literalExpression "config.services.gunicorn.instances.<name>.app.package.wsgiModule";
+      description = ''
+        Module entry-point of the WSGI app.
+        Defaults to the one exposed by the WSGI application package
+        through its `passthru.wsgiModule` attribute, if it is defined.
+      '';
+    };
+
+    process.extraArgs = lib.mkOption {
+      type = lib.types.attrsOf lib.types.str;
+      default = { };
+      description = "Extra command line arguments to pass to gunicorn.";
+    };
+
+    process.unit = lib.mkOption {
+      type = lib.types.str;
+      default = "gunicorn-${config._module.args.name}";
+      defaultText = lib.literalExpression "gunicorn-\${config.services.gunicorn.instances.<name>.name}";
+      description = "Name for the systemd unit of this instance.";
+    };
+
+    process.user = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        User as which this instance of gunicorn will be run.
+
+        It will be dynamically allocated if unspecified or if the name does not match a static user.
+      '';
+    };
+
+    process.group = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        Group as which this instance of gunicorn will be run.
+
+        It will be dynamically allocated if unspecified or if the name does not match a static group.
+      '';
+    };
+
+    socket.type = lib.mkOption {
+      type = lib.types.enum [
+        "unix"
+        "tcp"
+      ];
+      default = "unix";
+      description = "Socket type: 'unix' or 'tcp'.";
+    };
+
+    socket.address = lib.mkOption {
+      type = lib.types.str;
+      default = "/run/${config.process.unit}.sock";
+      defaultText = lib.literalExpression ''
+        /run/''${config.services.gunicorn.instances.<name>.process.unit}.sock
+      '';
+      example = "1.2.3.4:5678";
+      description = ''
+        Socket address.
+        In case of a UNIX socket, this should be its filesystem path.
+      '';
+    };
+
+    socket.user = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        User to be set as owner of the UNIX socket.
+      '';
+    };
+
+    socket.group = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      description = ''
+        Group to be set as owner of the UNIX socket.
+      '';
+    };
+
+    socket.mode = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = if config.socket.type == "unix" then "0600" else null;
+      defaultText = lib.literalExpression ''
+        if config.services.gunicorn.instances.<name>.socket.type == "unix" then "0600" else null
+      '';
+      description = ''
+        Mode to be set on the UNIX socket.
+        Defaults to private to the socket's owner.
+      '';
+    };
+  };
+}
