From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Sat, 17 Oct 2026 22:58:23 +0000
Message-ID: <569770.c6242693829@nixpkgs.nixlore.dev>
In-Reply-To: <569770@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#issuecomment-6242693829
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on `aarch64-darwin`. Sometimes I get this error message as well:
```
Error: Desktop IPC handler failed
    at cee (oc://renderer/assets/main-CCJYIRL1.js:2:30356)
    at see (oc://renderer/assets/main-CCJYIRL1.js:2:30022)
    at MessagePort.<anonymous> (oc://renderer/assets/main-CCJYIRL1.js:2:28739)



────────────────────────────────────────
Caused by:
{
  "name": "UnknownError",
  "message": "An error occurred in Effect.tryPromise",
  "cause": {
    "name": "Error",
    "message": "Timed out waiting for the background service to start"
  }
}
```
See https://github.com/anomalyco/opencode/blob/042d0832f5f3a73eaa039a58a7d565776f6d4290/packages/client/src/effect/service.ts#L125. It seems the Desktop application isn't able to connect to the CLI service.

Another issue when running the `opencode-desktop` binary instead of the application:
```
 > result/bin/opencode-desktop
[1018/110137.753741:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
[1018/110137.753883:FATAL:electron/shell/app/electron_main_delegate_mac.mm:66] Unable to find helper app
```
Replacing the symbolic link with `makeWrapper` fixes the issue
```diff
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -157,7 +157,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       (lib.optionalString stdenvNoCC.hostPlatform.isDarwin ''
         mkdir -p $out/Applications $out/bin
         mv packages/desktop/dist/mac-*/OpenCode.app "$out/Applications/OpenCode.app"
-        ln -s "$out/Applications/OpenCode.app/Contents/MacOS/OpenCode" $out/bin/opencode-desktop
+        makeWrapper "$out/Applications/OpenCode.app/Contents/MacOS/OpenCode" $out/bin/opencode-desktop
       '')
       (lib.optionalString stdenvNoCC.hostPlatform.isLinux ''
         mkdir -p $out/opt/opencode-desktop
```
