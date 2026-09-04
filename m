From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Fri, 04 Sep 2026 01:39:43 +0000
Message-ID: <557896.rc3930156185@nixpkgs.nixlore.dev>
In-Reply-To: <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.patch.aadf094af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3930156185
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix b/pkgs/development/compilers/swift/by-name/ll/llvmPackages/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +            patches = (old.patches or [ ]) ++ [
> +              # The LLDB build on Linux assumes the rpath is set relative to the toolchain and that `SWIFT_LIBRARY_DIR`
> +              # consists of only one path (and is not a list). It needs to point to the stdlib.
> +              ./patches/lldb/0001-Set-stdlib-path-on-Linux.patch
> +              # Otherwise, linking `lldb-server` fails with a missing symbol error on Linux.
> +              ./patches/lldb/0002-Link-lldb-server-to-swiftCore.patch
> +              # Don’t resolve the liblldb symlink to help it find the Swift toolchain that it’s linked into.
> +              ./patches/lldb/0003-Don-t-follow-symlinks-when-finding-liblldb.patch

Finally got darwin swift built and I found repl is borked:

```
> printf 'print(6 * 7)\n:quit\n' |
    LLDB_DEBUGSERVER_PATH="$debugserver" \
    nix-shell -I nixpkgs=. -p swift --run 'swift repl -v'
Swift version 6.2.4 (swift-6.2.4-RELEASE)
Target: arm64-apple-macosx26.0
/nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/bin/lldb '--repl=-Xllvm -aarch64-use-tbi -enable-objc-interop -sdk /nix/store/igi2fjqisgd5zff9mqblxzlcfs3m0mcp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk -color-diagnostics -Xcc -fcolor-diagnostics -empty-abi-descriptor -no-auto-bridging-header-chaining -in-process-plugin-server-path /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/lib/swift/host/libSwiftInProcPluginServer.dylib -plugin-path /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/lib/swift/host/plugins -plugin-path /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/local/lib/swift/host/plugins -target-sdk-version 14.4 -target-sdk-name macosx14.4 -external-plugin-path /nix/store/igi2fjqisgd5zff9mqblxzlcfs3m0mcp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/lib/swift/host/plugins#/nix/store/igi2fjqisgd5zff9mqblxzlcfs3m0mcp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/bin/swift-plugin-server -external-plugin-path /nix/store/igi2fjqisgd5zff9mqblxzlcfs3m0mcp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/local/lib/swift/host/plugins#/nix/store/igi2fjqisgd5zff9mqblxzlcfs3m0mcp-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/bin/swift-plugin-server -L /nix/store/8gpvw4ay4Swift 6.2.4
Cannot create Swift scratch context (couldn't load the Swift stdlib)Cannot create Swi
```

But this works:

```
> LLDB_DEBUGSERVER_PATH="$debugserver" \
    nix-shell -I nixpkgs=. -p swift --run \
      'swift repl \
        -sdk /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX26.5.sdk \
        -v'
Swift version 6.2.4 (swift-6.2.4-RELEASE)
Target: arm64-apple-macosx26.0
/nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/bin/lldb '--repl=-Xllvm -aarch64-use-tbi -enable-objc-interop -sdk /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX26.5.sdk -color-diagnostics -Xcc -fcolor-diagnostics -empty-abi-descriptor -no-auto-bridging-header-chaining -in-process-plugin-server-path /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/lib/swift/host/libSwiftInProcPluginServer.dylib -plugin-path /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/lib/swift/host/plugins -plugin-path /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/local/lib/swift/host/plugins -target-sdk-version 26.5 -target-sdk-name macosx26.5 -external-plugin-path /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/usr/lib/swift/host/plugins#/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/usr/bin/swift-plugin-server -external-plugin-path /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/usr/local/lib/swift/host/plugins#/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/usr/bin/swift-plugin-server -L /nix/store/8gpvw4ay476956s4gzym9qpdjzv4mc3v-swift-6.2.4/lib'
42
```

---

The 0003 patch is not working on Darwin where dyld doesn't return symlink in the first place.

But this patch works:

```diff
--- a/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
+++ b/source/Host/macosx/objcxx/HostInfoMacOSXSwift.cpp
@@ -79,6 +79,15 @@ FileSpec HostInfoMacOSX::GetSwiftResourceDir() {
   static std::once_flag g_once_flag;
   static FileSpec g_swift_resource_dir;
   std::call_once(g_once_flag, []() {
+    // The executable and liblldb may be installed in separate outputs. Prefer
+    // the executable because it is colocated with the complete Swift resource
+    // directory in that layout.
+    FileSpec program_dir = HostInfo::GetProgramFileSpec();
+    program_dir.RemoveLastPathComponent();
+    ComputeSwiftResourceDirectory(program_dir, g_swift_resource_dir, true);
+    if (g_swift_resource_dir)
+      return;
+
     FileSpec lldb_file_spec = HostInfo::GetShlibDir();
     ComputeSwiftResourceDirectory(lldb_file_spec, g_swift_resource_dir, true);
     Log *log = GetLog(LLDBLog::Host);

```
