From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rns-over-icmp: init at 0-unstable-2025-11-24
Date: Wed, 17 Jun 2026 11:43:33 +0000
Message-ID: <532635.patch.782de1809fd5@nixpkgs.nixlore.dev>
In-Reply-To: <532635@nixpkgs.nixlore.dev>
References: <532635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532635/commits/782de1809fd54a509756163f7011bca95d567dd6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rns-over-icmp/cli.py         | 122 +++++++++++++++++++
 pkgs/by-name/rn/rns-over-icmp/package.nix    |  51 ++++++++
 pkgs/by-name/rn/rns-over-icmp/pyproject.toml |  32 +++++
 3 files changed, 205 insertions(+)
 create mode 100644 pkgs/by-name/rn/rns-over-icmp/cli.py
 create mode 100644 pkgs/by-name/rn/rns-over-icmp/package.nix
 create mode 100644 pkgs/by-name/rn/rns-over-icmp/pyproject.toml

diff --git a/pkgs/by-name/rn/rns-over-icmp/cli.py b/pkgs/by-name/rn/rns-over-icmp/cli.py
new file mode 100644
index 000000000000..6f02e1c96544
--- /dev/null
+++ b/pkgs/by-name/rn/rns-over-icmp/cli.py
@@ -0,0 +1,122 @@
+import errno
+import logging
+import logging.handlers
+import os
+import sys
+import threading
+
+from icmp_tunnel import MTU, Server, Client
+
+
+def main():
+    import argparse
+
+    logger = logging.getLogger(__name__)
+
+    parser = argparse.ArgumentParser(description="ICMP Tunnel - Server/Client")
+    parser.add_argument("mode", choices=["server", "client"], help="Run mode: server or client")
+    parser.add_argument("--mtu", type=int, default=MTU, help=f"MTU size (default: {MTU})")
+    parser.add_argument("--dst", type=str, help="Destination IP (required for client mode)")
+    parser.add_argument("--iface", type=str, help="Network interface (default: eth0)")
+    parser.add_argument("--verbose", "-v", action="store_true", help="Enable verbose logging")
+
+    args = parser.parse_args()
+
+    if args.verbose:
+        for handler in logging.getLogger().handlers:
+            if isinstance(handler, logging.StreamHandler) and not isinstance(
+                handler, logging.handlers.RotatingFileHandler
+            ):
+                handler.setLevel(logging.DEBUG)
+
+    def receive_messages(tunnel, stop_event):
+        stdout_fd = sys.stdout.fileno()
+
+        while not stop_event.is_set():
+            try:
+                for received_data in tunnel.recv():
+                    if not received_data:
+                        continue
+
+                    try:
+                        os.write(stdout_fd, received_data)
+                    except OSError as e:
+                        if e.errno == errno.EPIPE:
+                            stop_event.set()
+                            return
+                        stop_event.set()
+                        return
+
+            except Exception as e:
+                logger.error("tunnel.recv() error: %s", e)
+                return
+
+    def read_stdin_bytes():
+        try:
+            data = os.read(0, 1024)
+            if not data:
+                return None
+            return data
+        except KeyboardInterrupt:
+            return None
+
+    try:
+        if args.mode == "server":
+            if args.dst:
+                parser.error("--dst is not used in server mode")
+
+            if not args.iface:
+                parser.error("--iface must be set in server mode")
+
+            logger.info("Starting server on interface %s with MTU=%s...", args.iface, args.mtu)
+            server = Server(iface=args.iface, mtu=args.mtu)
+            server.start()
+            logger.info("Server started on interface %s with MTU=%s", args.iface, args.mtu)
+
+            stop_event = threading.Event()
+            receive_thread = threading.Thread(
+                target=receive_messages, args=(server, stop_event), daemon=True
+            )
+            receive_thread.start()
+
+            try:
+                while True:
+                    message = read_stdin_bytes()
+                    if message:
+                        server.send(message)
+            except KeyboardInterrupt:
+                logger.info("Stopping server...")
+                stop_event.set()
+                server.stop()
+
+        elif args.mode == "client":
+            if not args.dst:
+                parser.error("--dst is required for client mode")
+
+            client = Client(dst=args.dst, mtu=args.mtu)
+            client.start()
+            logger.info("Client started, connecting to %s with MTU=%s", args.dst, args.mtu)
+
+            stop_event = threading.Event()
+            receive_thread = threading.Thread(
+                target=receive_messages, args=(client, stop_event), daemon=True
+            )
+            receive_thread.start()
+
+            try:
+                while True:
+                    message = read_stdin_bytes()
+                    if message:
+                        client.send(message)
+            except KeyboardInterrupt:
+                logger.info("Stopping client...")
+                stop_event.set()
+                client.stop()
+
+    except Exception as e:
+        logger.error("Error: %s", e)
+        sys.exit(1)
+
+
+if __name__ == "__main__":
+    main()
diff --git a/pkgs/by-name/rn/rns-over-icmp/package.nix b/pkgs/by-name/rn/rns-over-icmp/package.nix
new file mode 100644
index 000000000000..bcbfee321943
--- /dev/null
+++ b/pkgs/by-name/rn/rns-over-icmp/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "rns-over-icmp";
+  version = "0-unstable-2025-11-24";
+  pyproject = true;
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "matvik22000";
+    repo = "rns-over-icmp";
+    rev = "c307047c79de2e9781d1f827596506c3066994de";
+    hash = "sha256-XxjoinQAHKq8xW+VJkEu2ohrOE312c6KFZKWZcxj6wI=";
+  };
+
+  postPatch = ''
+    cp ${./pyproject.toml} pyproject.toml
+    cp ${./cli.py} cli.py
+  '';
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = [
+    python3Packages.scapy
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/rns-over-icmp \
+      --set-default ICMP_TUNNEL_LOG_FILE "/tmp/rns-over-icmp.log" \
+      --set PYTHONPATH $PYTHONPATH
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Script that allows using ICMP PING packets as a transport layer for Reticulum";
+    homepage = "https://github.com/matvik22000/rns-over-icmp";
+    license = lib.licenses.unfree; # FIXME: nix-init did not find a license
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "rns-over-icmp";
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/rn/rns-over-icmp/pyproject.toml b/pkgs/by-name/rn/rns-over-icmp/pyproject.toml
new file mode 100644
index 000000000000..fddff3d9d43c
--- /dev/null
+++ b/pkgs/by-name/rn/rns-over-icmp/pyproject.toml
@@ -0,0 +1,32 @@
+[build-system]
+requires = ["setuptools", "wheel"]
+build-backend = "setuptools.build_meta"
+
+[project]
+name = "rns-over-icmp"
+version = "0.1.0"
+description = "ICMP tunnel for Reticulum/RNS traffic"
+readme = "README.md"
+requires-python = ">=3.10"
+authors = [
+  { name = "matvik22000" }
+]
+dependencies = [
+  "scapy"
+]
+keywords = ["icmp", "tunnel", "network", "reticulum", "rns", "scapy"]
+classifiers = [
+  "Programming Language :: Python :: 3",
+  "Programming Language :: Python :: 3 :: Only",
+  "Programming Language :: Python :: 3.10",
+  "Programming Language :: Python :: 3.11",
+  "Operating System :: OS Independent",
+  "Topic :: Internet",
+  "Topic :: System :: Networking"
+]
+
+[tool.setuptools]
+py-modules = ["icmp_tunnel", "cli"]
+
+[project.scripts]
+rns-over-icmp = "cli:main"
