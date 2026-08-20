From: "Iain Lane" <iain@orangesquash.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] eitype: init at 0.2.2
Date: Thu, 20 Aug 2026 12:12:45 +0000
Message-ID: <554678.patch.a333594531f8@nixpkgs.nixlore.dev>
In-Reply-To: <554678@nixpkgs.nixlore.dev>
References: <554678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554678/commits/a333594531f831253162dea9f70c54854de9ea33
X-GitHub-Login: iainlane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

eitype types text through the Emulated Input protocol on Wayland,
using either the RemoteDesktop portal or a direct EI socket.

Build and version checks do not verify that keyboard events reach an
EI server. Add headless package tests against libei's demo server.
The portal test uses xdg-desktop-portal with a test backend that
grants keyboard access and returns an EI socket. Both tests check the
complete key event sequence for lowercase text, uppercase text and
Return.

Assisted-by: Codex (GPT-5)
Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/ei/eitype/package.nix       |  48 ++++++++++
 pkgs/by-name/ei/eitype/tests/default.nix |  39 ++++++++
 pkgs/by-name/ei/eitype/tests/portal.py   | 114 +++++++++++++++++++++++
 pkgs/by-name/ei/eitype/tests/test.py     |  94 +++++++++++++++++++
 4 files changed, 295 insertions(+)
 create mode 100644 pkgs/by-name/ei/eitype/package.nix
 create mode 100644 pkgs/by-name/ei/eitype/tests/default.nix
 create mode 100644 pkgs/by-name/ei/eitype/tests/portal.py
 create mode 100644 pkgs/by-name/ei/eitype/tests/test.py

diff --git a/pkgs/by-name/ei/eitype/package.nix b/pkgs/by-name/ei/eitype/package.nix
new file mode 100644
index 000000000000..a297aedaa938
--- /dev/null
+++ b/pkgs/by-name/ei/eitype/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libxkbcommon,
+  versionCheckHook,
+  nix-update-script,
+  callPackage,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "eitype";
+  version = "0.2.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "Adam-D-Lewis";
+    repo = "eitype";
+    tag = finalAttrs.version;
+    hash = "sha256-s5g6METDi8/jPEwZursorYWN8X96VlyVPtd8dCCVIlw=";
+  };
+
+  cargoHash = "sha256-k0JU3Y83aPHgQpyiG6DXxBzdYSMOmH42kPCxXWtNtkQ=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ libxkbcommon ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = callPackage ./tests { eitype = finalAttrs.finalPackage; };
+  };
+
+  meta = {
+    description = "Type text through the Emulated Input protocol on Wayland";
+    homepage = "https://github.com/Adam-D-Lewis/eitype";
+    changelog = "https://github.com/Adam-D-Lewis/eitype/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ iainlane ];
+    mainProgram = "eitype";
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/ei/eitype/tests/default.nix b/pkgs/by-name/ei/eitype/tests/default.nix
new file mode 100644
index 000000000000..f2b1bec44408
--- /dev/null
+++ b/pkgs/by-name/ei/eitype/tests/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  runCommand,
+  libei,
+  python3,
+  dbus,
+  xdg-desktop-portal,
+  eitype,
+}:
+let
+  server = libei.overrideAttrs (oldAttrs: {
+    postInstall = (oldAttrs.postInstall or "") + ''
+      install -Dm755 tools/eis-demo-server $out/bin/eis-demo-server
+    '';
+  });
+  python = python3.withPackages (ps: [ ps.dbus-next ]);
+  test =
+    portal:
+    runCommand "eitype-${if portal then "portal" else "socket"}-test"
+      {
+        nativeBuildInputs = [ python ] ++ lib.optionals portal [ dbus ];
+      }
+      ''
+        export HOME="$TMPDIR"
+        export XDG_RUNTIME_DIR="$TMPDIR/runtime"
+        export XDG_CACHE_HOME="$TMPDIR/cache"
+        mkdir -m700 "$XDG_RUNTIME_DIR"
+        unset LIBEI_SOCKET
+
+        ${lib.optionalString portal "dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf --"} python ${./.}/test.py \
+          ${lib.getExe eitype} ${server}/bin/eis-demo-server \
+          ${lib.optionalString portal "--portal ${xdg-desktop-portal}/libexec/xdg-desktop-portal"}
+        touch "$out"
+      '';
+in
+{
+  socket = test false;
+  portal = test true;
+}
diff --git a/pkgs/by-name/ei/eitype/tests/portal.py b/pkgs/by-name/ei/eitype/tests/portal.py
new file mode 100644
index 000000000000..81c8f60b6111
--- /dev/null
+++ b/pkgs/by-name/ei/eitype/tests/portal.py
@@ -0,0 +1,114 @@
+import asyncio
+import os
+import socket
+from pathlib import Path
+
+from dbus_next import Message, MessageType, Variant
+from dbus_next.aio import MessageBus
+
+
+class PortalBackend:
+    def __init__(self, socket_path: Path):
+        self.socket_path = socket_path
+        self.sockets: list[socket.socket] = []
+        self.calls: list[str] = []
+        self.sessions: set[str] = set()
+
+    def handle_message(self, message: Message) -> Message | None:
+        if message.message_type != MessageType.METHOD_CALL:
+            return None
+
+        if message.interface == "org.freedesktop.DBus.Properties":
+            properties = {}
+            if message.body[0] == "org.freedesktop.impl.portal.RemoteDesktop":
+                properties = {
+                    "version": Variant("u", 2),
+                    "AvailableDeviceTypes": Variant("u", 1),
+                }
+            if message.member == "GetAll":
+                return Message.new_method_return(message, "a{sv}", [properties])
+            if message.member == "Get":
+                return Message.new_method_return(
+                    message, "v", [properties[message.body[1]]]
+                )
+            return None
+
+        if message.interface == "org.freedesktop.impl.portal.Session":
+            assert message.path in self.sessions
+            if message.member == "Close":
+                return Message.new_method_return(message)
+            return None
+
+        if message.interface != "org.freedesktop.impl.portal.RemoteDesktop":
+            return None
+
+        self.calls.append(message.member)
+        match message.member:
+            case "CreateSession":
+                self.sessions.add(message.body[1])
+                return Message.new_method_return(message, "ua{sv}", [0, {}])
+            case "SelectDevices":
+                assert message.body[1] in self.sessions
+                assert message.body[3]["types"].value == 1
+                return Message.new_method_return(message, "ua{sv}", [0, {}])
+            case "Start":
+                assert message.body[1] in self.sessions
+                return Message.new_method_return(
+                    message, "ua{sv}", [0, {"devices": Variant("u", 1)}]
+                )
+            case "ConnectToEIS":
+                assert message.body[0] in self.sessions
+                connection = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
+                connection.connect(str(self.socket_path))
+                self.sockets.append(connection)
+                return Message.new_method_return(
+                    message, "h", [0], unix_fds=[connection.fileno()]
+                )
+        return None
+
+    async def __aenter__(self):
+        portals = Path("portals").absolute()
+        portals.mkdir()
+        (portals / "test.portal").write_text(
+            "[portal]\n"
+            "DBusName=org.freedesktop.impl.portal.Test\n"
+            "Interfaces=org.freedesktop.impl.portal.RemoteDesktop;\n"
+        )
+        (portals / "test-portals.conf").write_text("[preferred]\ndefault=test;\n")
+        os.environ["XDG_DESKTOP_PORTAL_DIR"] = str(portals)
+        os.environ["XDG_CURRENT_DESKTOP"] = "test"
+
+        self.bus = await MessageBus(negotiate_unix_fd=True).connect()
+        self.bus.add_message_handler(self.handle_message)
+        await self.bus.request_name("org.freedesktop.impl.portal.Test")
+        return self
+
+    async def wait_for_portal(self):
+        while True:
+            reply = await self.bus.call(
+                Message(
+                    destination="org.freedesktop.portal.Desktop",
+                    path="/org/freedesktop/portal/desktop",
+                    interface="org.freedesktop.DBus.Properties",
+                    member="Get",
+                    signature="ss",
+                    body=["org.freedesktop.portal.RemoteDesktop", "version"],
+                )
+            )
+            if reply.message_type == MessageType.METHOD_RETURN:
+                assert reply.body[0].value >= 2
+                return
+            await asyncio.sleep(0.05)
+
+    async def __aexit__(self, exc_type, exc_value, traceback):
+        for connection in self.sockets:
+            connection.close()
+        self.bus.disconnect()
+        await self.bus.wait_for_disconnect()
+        if exc_type is None:
+            assert self.calls == [
+                "CreateSession",
+                "SelectDevices",
+                "Start",
+                "ConnectToEIS",
+            ]
diff --git a/pkgs/by-name/ei/eitype/tests/test.py b/pkgs/by-name/ei/eitype/tests/test.py
new file mode 100644
index 000000000000..5c066868ab9b
--- /dev/null
+++ b/pkgs/by-name/ei/eitype/tests/test.py
@@ -0,0 +1,94 @@
+import argparse
+import asyncio
+import re
+from asyncio.subprocess import Process
+from collections.abc import AsyncIterator
+from contextlib import asynccontextmanager
+from pathlib import Path
+
+
+@asynccontextmanager
+async def process(*args: str, stdout: int | None = None) -> AsyncIterator[Process]:
+    child = await asyncio.create_subprocess_exec(*args, stdout=stdout)
+    try:
+        yield child
+    finally:
+        if child.returncode is None:
+            child.terminate()
+        await child.wait()
+
+
+async def read_events(server: Process, ready: asyncio.Event) -> list[tuple[int, str]]:
+    assert server.stdout is not None
+    events: list[tuple[int, str]] = []
+    async for line in server.stdout:
+        text = line.decode()
+        print(text, end="", flush=True)
+        if "waiting on " in text:
+            ready.set()
+        if match := re.search(r"key (\d+) \((press|release)\)", text):
+            events.append((int(match[1]), match[2]))
+        if "client eitype disconnected" in text:
+            return events
+    raise RuntimeError("EIS server exited before the client disconnected")
+
+
+async def run_client(eitype: str, *connection: str) -> None:
+    async with process(
+        eitype, *connection, "--layout-index", "0", "aA", "-k", "return"
+    ) as client:
+        assert await client.wait() == 0
+
+
+async def test(args: argparse.Namespace) -> None:
+    socket = Path("eis.sock").absolute()
+    ready = asyncio.Event()
+    async with (
+        process(
+            "stdbuf",
+            "-oL",
+            args.server,
+            "--socketpath",
+            str(socket),
+            "--layout",
+            "us",
+            stdout=asyncio.subprocess.PIPE,
+        ) as server,
+        asyncio.TaskGroup() as tasks,
+    ):
+        events = tasks.create_task(read_events(server, ready))
+        await ready.wait()
+
+        if args.portal:
+            from portal import PortalBackend
+
+            async with PortalBackend(socket) as backend, process(args.portal):
+                await backend.wait_for_portal()
+                await run_client(args.eitype)
+        else:
+            await run_client(args.eitype, "--socket", str(socket))
+
+        received = await events
+        expected = [
+            (30, "press"),
+            (30, "release"),
+            (42, "press"),
+            (30, "press"),
+            (30, "release"),
+            (42, "release"),
+            (28, "press"),
+            (28, "release"),
+        ]
+        assert received == expected, f"Unexpected keyboard events: {received}"
+
+
+async def main() -> None:
+    parser = argparse.ArgumentParser()
+    parser.add_argument("eitype")
+    parser.add_argument("server")
+    parser.add_argument("--portal")
+    async with asyncio.timeout(30):
+        await test(parser.parse_args())
+
+
+asyncio.run(main())
