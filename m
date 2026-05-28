From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: element-desktop: app crashes on macOS 26.5
Date: Thu, 28 May 2026 01:58:58 +0000
Message-ID: <525087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525087
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

macOS 26.5: Element.app crashes on startup.

### Steps to reproduce

Start the app on macOS 26.5.

### Expected behaviour

Should start.

### Screenshots

_No response_

### Relevant log output
```console
-28 02:58:38.873831+0200  localhost storekitagent[1857]: (AppStoreFoundation) [com.apple.appstorefoundation:Default] Failed to parse receipt at /nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt: Error Domain=NSCocoaErrorDomain Code=260 "Die Datei „receipt“ konnte nicht geöffnet werden, da sie nicht existiert." UserInfo={NSFilePath=/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt, NSURL=file:///nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt, NSUnderlyingError=0x98900cab0 {Error Domain=NSPOSIXErrorDomain Code=2 "No such file or directory"}}
2026-05-28 02:58:38.874417+0200  localhost storekitagent[1857]: Accepting new connection .Element-wrapped[61111]
2026-05-28 02:58:38.876747+0200  localhost storekitagent[1857]: (AppStoreFoundation) [com.apple.appstorefoundation:Default] Failed to parse receipt at /nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt: Error Domain=NSCocoaErrorDomain Code=260 "Die Datei „receipt“ konnte nicht geöffnet werden, da sie nicht existiert." UserInfo={NSFilePath=/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt, NSURL=file:///nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt, NSUnderlyingError=0x98900de90 {Error Domain=NSPOSIXErrorDomain Code=2 "No such file or directory"}}
2026-05-28 02:58:38.876893+0200  localhost storekitagent[1857]: Accepting new connection .Element-wrapped[61111]
2026-05-28 02:58:38.876897+0200  localhost storekitagent[1857]: (AppStoreFoundation) [com.apple.appstorefoundation:Default] Failed to parse receipt at /nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt: Error Domain=NSCocoaErrorDomain Code=260 "Die Datei „receipt“ konnte nicht geöffnet werden, da sie nicht existiert." UserInfo={NSFilePath=/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt, NSURL=file:///nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/_MASReceipt/receipt, NSUnderlyingError=0x98900e070 {Error Domain=NSPOSIXErrorDomain Code=2 "No such file or directory"}}
2026-05-28 02:58:38.877582+0200  localhost storekitagent[1857]: [com.apple.storekit:Default] [50490b3e_SK1] Running task with context: ([Client] im.riot.app (Element) Sandbox)
2026-05-28 02:58:38.877651+0200  localhost storekitagent[1857]: [com.apple.storekit:Default] [Default] Running task with context: ([Client] im.riot.app (Element) Sandbox)
2026-05-28 02:58:38.877745+0200  localhost storekitagent[1857]: [com.apple.storekit:Default] [Default] Running task with context: ([Client] im.riot.app (Element) Sandbox)
2026-05-28 02:58:38.879073+0200  localhost storekitagent[1857]: Connection to .Element-wrapped[61111] invalidated
2026-05-28 02:58:39.472160+0200  localhost kernel[0]: (AppleMobileFileIntegrity) AMFI: '/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/Frameworks/Element Helper.app/Contents/MacOS/Element Helper' is adhoc signed.
2026-05-28 02:58:39.473266+0200  localhost amfid[166]: /nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/Frameworks/Element Helper.app/Contents/MacOS/Element Helper not valid: Error Domain=AppleMobileFileIntegrityError Code=-423 "The file is adhoc signed or signed by an unknown certificate chain" UserInfo={NSURL=file:///nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/Frameworks/Element%20Helper.app/Contents/MacOS/Element%20Helper, NSLocalizedDescription=The file is adhoc signed or signed by an unknown certificate chain}
2026-05-28 02:58:39.496539+0200  localhost kernel[0]: Element Helper[61115] triggered unnest of range 0x1ee000000->0x1f2000000 of DYLD shared region in VM map 0x5020e2d889bc06f1. While not abnormal for debuggers, this increases system memory footprint almost permanently (until the shared region is re-slid).
...
2026-05-28 02:58:49.109164+0200  localhost WindowManager[1642]: [com.apple.windowmanagement:xpcconnection] Connection activated | (61111) Element
2026-05-28 02:58:49.174507+0200  localhost intelligencecontextd[50691]: (UIIntelligenceSupportAgent) [com.apple.UIIntelligenceSupport:xpc] Accepting new connection ConnectionID(34, ProcessInfo(".Element-wrapped", pid: 61111))
2026-05-28 02:58:49.310879+0200  localhost tccd[222]: [com.apple.TCC:access] AUTHREQ_ATTRIBUTION: msgID=221.193, attribution={responsible={TCCDProcess: identifier=bash, pid=61111, auid=502, euid=502, responsible_path=/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash, binary_path=/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/MacOS/.Element-wrapped}, accessing={TCCDProcess: identifier=.Element-wrapped, pid=61111, auid=502, euid=502, binary_path=/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/MacOS/.Element-wrapped}, requesting={TCCDProcess: identifier=com.apple.WindowServer, pid=221, auid=88, euid=88, binary_path=/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/Resources/WindowServer}, },
2026-05-28 02:58:49.310888+0200  localhost tccd[222]: [com.apple.TCC:access] requestor: TCCDProcess: identifier=com.apple.WindowServer, pid=221, auid=88, euid=88, binary_path=/System/Library/PrivateFrameworks/SkyLight.framework/Versions/A/Resources/WindowServer is checking access for accessor TCCDProcess: identifier=.Element-wrapped, pid=61111, auid=502, euid=502, binary_path=/nix/store/cwjk8rfx30nwj1imbk103x573achpdvk-element-desktop-1.12.14/Applications/Element.app/Contents/MacOS/.Element-wrapped
2026-05-28 02:59:05.259875+0200  localhost intelligencecontextd[50691]: (UIIntelligenceSupportAgent) [com.apple.UIIntelligenceSupport:xpc] client ConnectionID(34, ProcessInfo(".Element-wrapped", pid: 61111)) disconnected
2026-05-28 02:59:05.315767+0200  localhost kernel[0]: (AppleMobileFileIntegrity) AMFI: Denying core dump for pid 61111 (.Element-wrapped)
2026-05-28 02:59:05.315842+0200  localhost kernel[0]: .Element-wrapped[61111] Corpse allowed 1 of 5
2026-05-28 02:59:05.316139+0200  localhost WindowServer[221]: (SkyLight) [com.apple.SkyLight.processes:Lifecycle] 0[outside of RPC]: Process death: 0x0-0x9e09e (Element) connectionID: A01F3 pid: 61111 in session 0x101
2026-05-28 02:59:05.316171+0200  localhost WindowServer[221]: (BaseBoard) [com.apple.SkyLight.processes:Focus] <BSCompoundAssertion:0x887805400> ([FocusManager:257]-deferringPolicyEvaluationSuppression) acquire for reason:process death - 0x0-0x9e09e (Element) acq:0x8877f5dc0 count:1
2026-05-28 02:59:05.317441+0200  localhost WindowManager[1642]: [com.apple.windowmanagement:xpcconnection] Connection invalidated | (61111) Element
2026-05-28 02:59:05.319800+0200  localhost launchd[1]: [gui/502/application.im.riot.app.293145328.373374654 [61111]:] exited due to SIGABRT | sent by .Element-wrapped[61111], ran for 27082ms
2026-05-28 02:59:05.322761+0200  localhost WindowServer[221]: (SkyLight) [com.apple.SkyLight.processes:Focus] 0[outside of RPC]: [FocusManager:257] update to deferring policy requested for reason: permitted list updated - 0x0-0x9e09e removed - but we are suppressing evaluation for reasons: {(
    "process death - 0x0-0x9e09e (Element)"
)}
2026-05-28 02:59:05.323259+0200  localhost WindowServer[221]: (SkyLight) [com.apple.SkyLight.processes:Focus] 0[outside of RPC]: [FocusManager:257] update to deferring policy requested for reason: permitted list updated - 0x1-0xeeb7 removed - but we are suppressing evaluation for reasons: {(
    "process death - 0x0-0x9e09e (Element)"
)}
2026-05-28 02:59:05.324544+0200  localhost WindowServer[221]: (SkyLight) [com.apple.SkyLight.processes:Focus] 0[outside of RPC]: [FocusManager:257] update to deferring policy requested for reason: updated frontmost process - but we are suppressing evaluation for reasons: {(
    "process death - 0x0-0x9e09e (Element)"
)}
2026-05-28 02:59:05.335619+0200  localhost storekitagent[1857]: Connection to .Element-wrapped[61111] invalidated
2026-05-28 02:59:05.345482+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:AppExit] -[ApplicationManager handleCASEvent:withData:] | CAS notification for appDeath for im.riot.app with asn: LSASN:{hi=0x0;lo=0x9e09e} for bundle path: /Users/louis/Applications/Home Manager Apps/Element.app with URL: file:///Users/louis/Applications/Home%20Manager%20Apps/Element.app/
2026-05-28 02:59:05.345500+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:Standard] -[Application setState:] | enter: <Application: 0xb20f1f2a0: Element> state 3
2026-05-28 02:59:05.345505+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | for app:Element, _appTrackingState = 2
2026-05-28 02:59:05.345507+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | App: Element, quit, updating active tracking timer
2026-05-28 02:59:05.345632+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:Standard] -[Application setState:] | enter: <Application: 0xb20f1f2a0: Element> state 4
2026-05-28 02:59:05.345635+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | for app:Element, _appTrackingState = 2
2026-05-28 02:59:05.345637+0200  localhost loginwindow[224]: [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | App: Element, quit, updating active tracking timer
2026-05-28 02:59:07.982622+0200  localhost ReportCrash[1775]: Formulating fatal 309 report for corpse[61111] .Element-wrapped
```
### Additional context

I'm seeing this at the same time in crash reports:
```
Translated Report (Full Report Below)
-------------------------------------
Process:             iconservicesagent [61096]
Path:                /System/Library/CoreServices/iconservicesagent
Identifier:          iconservicesagent
Version:             ???
Code Type:           ARM-64 (Native)
Role:                Default
Parent Process:      launchd [1]
Coalition:           com.apple.iconservices.iconservicesagent [667]
User ID:             502

Date/Time:           2026-05-28 02:58:28.8703 +0200
Launch Time:         2026-05-28 02:58:28.6801 +0200
Hardware Model:      MacBookPro18,3
OS Version:          macOS 26.5 (25F71)
Release Type:        User

Crash Reporter Key:  4DCE7E1E-73C0-B340-BF17-C51835E349F9
Incident Identifier: 1D24670C-CB82-49F0-ADE0-B50D515186DC

Sleep/Wake UUID:       77F6CA14-318F-4A9C-8125-51EF474769E6

Time Awake Since Boot: 2100 seconds
Time Since Wake:       50 seconds

System Integrity Protection: enabled

Triggered by Thread: 3, Dispatch Queue: com.apple.iconservices.cleanup

Exception Type:    EXC_CRASH (SIGABRT)
Exception Codes:   0x0000000000000000, 0x0000000000000000

Termination Reason:  Namespace SIGNAL, Code 6, Abort trap: 6
Terminating Process: iconservicesagent [61096]


Application Specific Information:
abort() called

```
### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: aarch64-darwin
Additional system types: aarch64-darwin, x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/louis/.config/nix/nix.conf:/Users/louis/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/9cmd0ndw7ayks01676lav4pbf929c76c-lix-2.94.2/share`
 - channels(root): `""`
 - channels(louis): `"home-manager"`
 - nixpkgs: `/nix/store/2z7ris6v1f11jqidj1iaw1iwafr7lv5x-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@Ma27 @fadenb @mguentner @D4ndellion @NickCao @teutat3s
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/525087
