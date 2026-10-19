From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/82] swift: 6.3.3 -> 6.4.0
Date: Mon, 19 Oct 2026 23:43:25 +0000
Message-ID: <574002.rc4319999148@nixpkgs.nixlore.dev>
In-Reply-To: <574002.patch.65951e2e9769@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev> <574002.patch.65951e2e9769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002#discussion_r4319999148
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix

My clanker says that we need to include inproc for Darwin too because the XPC service [needs](https://github.com/swiftlang/sourcekit-lsp/blob/1c9871b3a0c96232d3a4db8399913198395c4303/Sources/SwiftSourceKitPlugin/Plugin.swift#L173-L175) inproc itself.

Without it, XPC service crashes when LSP tries to request an action from it.

Crash stack
```
Thread 3 Crashed::  Dispatch queue: message-handling
0   libswiftCore.dylib            	       0x19a6e8cc8 _assertionFailure(_:_:file:line:flags:) + 172
1   libSwiftSourceKitPlugin.dylib 	       0x10f2bb820 SourceKitD.servicePluginApi.getter + 384
2   libSwiftSourceKitPlugin.dylib 	       0x10f288afc sourcekitd_plugin_initialize_2(_:_:) + 1088
3   SourceKitService              	       0x105ddfe3c loadPlugin(llvm::StringRef, sourcekitd::PluginInitParams&) (.llvm.5396727570127112793) + 280
4   SourceKitService              	       0x105ddfccc sourcekitd::loadPlugins(llvm::ArrayRef<std::__1::basic_string<char, std::__1::char_traits<char>, std::__1::allocator<char>>>, sourcekitd::PluginInitParams&) + 240
5   SourceKitService              	       0x105ddedb8 void std::__1::__call_once_proxy[abi:fqn220106]<std::__1::tuple<getInitializationInfo(_xpc_connection_s*)::$_0&&>>(void*) + 332
6   libc++.1.dylib                	       0x186ddb3b8 std::__1::__call_once(unsigned long volatile&, void*, void (*)(void*)) + 196
7   SourceKitService              	       0x105dddcf4 invocation function for block in sourcekitdServer_event_handler(_xpc_connection_s*) + 400
8   libdispatch.dylib             	       0x186d0ea28 _dispatch_call_block_and_release + 32
9   libdispatch.dylib             	       0x186d284b0 _dispatch_client_callout + 16
10  libdispatch.dylib             	       0x186d17030 _dispatch_lane_serial_drain + 740
11  libdispatch.dylib             	       0x186d17b2c _dispatch_lane_invoke + 392
12  libdispatch.dylib             	       0x186d21e34 _dispatch_root_queue_drain_deferred_wlh + 284
13  libdispatch.dylib             	       0x186d21734 _dispatch_workloop_worker_thread + 720
14  libsystem_pthread.dylib       	       0x186ec5ec0 _pthread_wqthread + 292
15  libsystem_pthread.dylib       	       0x186ec4c10 start_wqthread + 8
```
Reproduction package
This can be triggered by:
```
swift_toolchain=/nix/store/x874vhiac5i4gniiim5ybgzh8hzzfcn9-swift-6.4.0
swift_lmdb=/nix/store/lzc62wjp91djki3qqf392sylrdp78mhp-swift-lmdb-6.4.0

SOURCEKIT_TOOLCHAIN_PATH="$swift_toolchain" \
DYLD_LIBRARY_PATH="$swift_lmdb/lib" \
/run/current-system/sw/bin/python3 /private/tmp/swift64-lsp.py \
  "$swift_toolchain/bin/sourcekit-lsp"
```
(`DYLD_*` is a workaround for another lsp bug, see another comment.)

The `swift64-lsp.py` script that loads LSP and triggers a hover action:
```python
import json
import os
import pathlib
import queue
import shutil
import subprocess
import sys
import tempfile
import threading
import time


def read_messages(stream, messages):
    while True:
        headers = {}
        while True:
            line = stream.readline()
            if not line:
                messages.put({"eof": True})
                return
            if line == b"\r\n":
                break
            key, value = line.decode().split(":", 1)
            headers[key.lower()] = value.strip()
        messages.put(json.loads(stream.read(int(headers["content-length"]))))


def main():
    root = pathlib.Path(tempfile.mkdtemp(prefix="swift64-lsp-"))
    source = root / "main.swift"
    shutil.copyfile(pathlib.Path(__file__).with_suffix(".swift"), source)
    stderr_path = root / "stderr.log"
    messages = queue.Queue()
    environment = os.environ.copy()
    library_path = environment.pop("REVIEW_LIBRARY_PATH", None)
    if library_path:
        environment["LD_LIBRARY_PATH"] = library_path

    with stderr_path.open("wb") as stderr:
        process = subprocess.Popen(
            [sys.argv[1]], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=stderr,
            env=environment
        )
        threading.Thread(
            target=read_messages, args=(process.stdout, messages), daemon=True
        ).start()

        def send(message):
            data = json.dumps({"jsonrpc": "2.0", **message}).encode()
            process.stdin.write(f"Content-Length: {len(data)}\r\n\r\n".encode() + data)
            process.stdin.flush()

        def response(request_id):
            deadline = time.monotonic() + 45
            while time.monotonic() < deadline:
                message = messages.get(timeout=max(0.1, deadline - time.monotonic()))
                print(json.dumps(message), flush=True)
                if message.get("id") == request_id:
                    return message
                if message.get("eof"):
                    raise RuntimeError("Language server closed stdout")
            raise TimeoutError("Language server response timed out")

        try:
            send({"id": 1, "method": "initialize", "params": {
                "processId": os.getpid(), "rootUri": root.as_uri(),
                "capabilities": {}, "workspaceFolders": [{"uri": root.as_uri(), "name": "review"}]
            }})
            initialized = response(1)
            assert "result" in initialized
            send({"method": "initialized", "params": {}})
            send({"method": "textDocument/didOpen", "params": {"textDocument": {
                "uri": source.as_uri(), "languageId": "swift", "version": 1,
                "text": source.read_text()
            }}})
            send({"id": 2, "method": "textDocument/hover", "params": {
                "textDocument": {"uri": source.as_uri()},
                "position": {"line": 1, "character": 8}
            }})
            hover = response(2)
            assert hover.get("result"), "No semantic hover result"
            send({"id": 3, "method": "shutdown", "params": None})
            response(3)
            send({"method": "exit", "params": None})
            process.wait(timeout=10)
            print("LSP semantic hover PASS", process.returncode, root)
        finally:
            if process.poll() is None:
                process.kill()
                process.wait()
            print(stderr_path.read_text(errors="replace"))


if __name__ == "__main__":
    main()
```
