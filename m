From: "dinckelman" <dinckelman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-bin: Malformed signature in the wrapper causes a SIGKILL instantly
Date: Thu, 05 Nov 2026 18:51:12 +0000
Message-ID: <583738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583738
X-GitHub-Login: dinckelman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`firefox-bin` (~~potentially other variants too, have not tested~~ Confirmed to be limited to just this package) fail to open on aarch64-darwin with the following log

The same result can be achieved by opening either Firefox.app (from Spotlight/Raycast, or via `open Firefox.app`, as well as opening the binary `${pkgs.firefox-bin}/Applications/Firefox.app/Contents/macOS/firefox` directly.

### Steps to reproduce

Install firefox through the nix module, or home-manager. Attempt to launch

### Expected behaviour

It should launch. Receives SIGKILL with the log above instead

### Relevant log output
```console
2026-11-05 20:01:06.325 Df syspolicyd[485:12606c] [com.apple.network:] -[NWConcrete_nw_resolver initWithEndpoint:parameters:path:log_str:] [R1116] created for Hostname#0c16c03e:0 using: generic, attribution: developer
2026-11-05 20:01:06.325 Df syspolicyd[485:12606c] [com.apple.network:] nw_resolver_set_update_handler_block_invoke [R1116] started
2026-11-05 20:01:12.402 Df runningboardd[453:1260b1] [com.apple.runningboard:general] Launch request for app<application.org.mozilla.firefox.108730838.108758807(501)>[0] is using uid 501 (divined from auid 501 euid 501)
2026-11-05 20:01:12.402 Df runningboardd[453:1260b1] [com.apple.runningboard:ttl] Acquiring assertion targeting app<application.org.mozilla.firefox.108730838.108758807(501)> from originator [osservice<com.apple.coreservices.uiagent(501)>:716] with description <RBSAssertionDescriptor| "LS launch org.mozilla.firefox" ID:453-716-61471 target:app<application.org.mozilla.firefox.108730838.108758807(501)> attributes:[
	<RBSDomainAttribute| domain:"com.apple.launchservicesd" name:"LaunchRoleUserInteractive" sourceEnvironment:"(null)">
	]>
2026-11-05 20:01:12.402 Df runningboardd[453:1260b1] [com.apple.runningboard:ttl] Assertion 453-716-61471 (target:app<application.org.mozilla.firefox.108730838.108758807(501)>) will be created as active
2026-11-05 20:01:12.404 Df runningboardd[453:126169] [com.apple.runningboard:process] Checking PreventLaunch: global:0 exPath:/nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/firefox predicates:(null) allow:(null)
2026-11-05 20:01:12.404 Df runningboardd[453:126169] [com.apple.runningboard:job] Creating and launching job for: app<application.org.mozilla.firefox.108730838.108758807(501)>
2026-11-05 20:01:12.404 Df runningboardd[453:126169] [com.apple.runningboard:general] _mutateContextIfNeeded called for org.mozilla.firefox
2026-11-05 20:01:12.404 Df runningboardd[453:126169] [com.apple.runningboard:job] app<application.org.mozilla.firefox.108730838.108758807(501)>: -[RBPersonaManager personaForIdentity:context:personaUID:personaUniqueString:] required 0.000000 ms (wallclock); resolved to {4294967295, (null)}
2026-11-05 20:01:12.405 Df launchd[1:125338] Coalition Cache Hit: app<application.org.mozilla.firefox.108730838.108758807(501)> [8395]
2026-11-05 20:01:12.414 Df launchd[1:125338] [gui/501/application.org.mozilla.firefox.108730838.108758807 [42556]:] Successfully spawned firefox[42556] because launch job demand
2026-11-05 20:01:12.416 Df runningboardd[453:126169] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] is not RunningBoard jetsam managed.
2026-11-05 20:01:12.416 Df runningboardd[453:126169] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] This process will not be managed.
2026-11-05 20:01:12.416 Df runningboardd[453:126169] [com.apple.runningboard:ttl] Now tracking process: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.416 Df runningboardd[453:126168] [com.apple.runningboard:monitor] Calculated state for app<application.org.mozilla.firefox.108730838.108758807(501)>: running-active (role: UserInteractive) (endowments: <private>)
2026-11-05 20:01:12.417 Df gamepolicyd[594:1260b7] [com.apple.runningboard:process] Hit the server for a process handle f00fdb40000a63c that resolved to: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.418 Df gamepolicyd[594:1260b7] [com.apple.runningboard:monitor] Received state update for 42556 (app<application.org.mozilla.firefox.108730838.108758807(501)>, running-active-NotVisible
2026-11-05 20:01:12.418 Df runningboardd[453:126169] [com.apple.runningboard:assertion] Using default underlying assertion for app: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.418 Df runningboardd[453:126169] [com.apple.runningboard:ttl] Acquiring assertion targeting [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] from originator [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] with description <RBSAssertionDescriptor| "RB Underlying Assertion" ID:453-453-61472 target:42556 attributes:[
	<RBSDomainAttribute| domain:"com.apple.underlying" name:"defaultUnderlyingAppAssertion" sourceEnvironment:"(null)">,
	<RBSAcquisitionCompletionAttribute| policy:AfterApplication>
	]>
2026-11-05 20:01:12.418 Df runningboardd[453:126169] [com.apple.runningboard:ttl] Assertion 453-453-61472 (target:[app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]) will be created as active
2026-11-05 20:01:12.418 Df runningboardd[453:1260b1] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring jetsam update because this process is not memory-managed
2026-11-05 20:01:12.418 Df runningboardd[453:1260b1] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring suspend because this process is not lifecycle managed
2026-11-05 20:01:12.418 Df runningboardd[453:1260b1] [com.apple.runningboard:ttl] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Set darwin role to: UserInteractive
2026-11-05 20:01:12.418 Df runningboardd[453:1260b1] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring GPU update because this process is not GPU managed
2026-11-05 20:01:12.418 Df runningboardd[453:1260b1] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring memory limit update because this process is not memory-managed
2026-11-05 20:01:12.419 Df runningboardd[453:1260b1] [com.apple.runningboard:monitor] Calculated state for app<application.org.mozilla.firefox.108730838.108758807(501)>: running-active (role: UserInteractive) (endowments: <private>)
2026-11-05 20:01:12.419 Df runningboardd[453:12616a] [com.apple.runningboard:general] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] reported to RB as running
2026-11-05 20:01:12.419 Df runningboardd[453:12616a] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring jetsam update because this process is not memory-managed
2026-11-05 20:01:12.419 Df runningboardd[453:12616a] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring suspend because this process is not lifecycle managed
2026-11-05 20:01:12.419 Df runningboardd[453:12616a] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring GPU update because this process is not GPU managed
2026-11-05 20:01:12.419 Df runningboardd[453:12616a] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring memory limit update because this process is not memory-managed
2026-11-05 20:01:12.420 Df runningboardd[453:126169] [com.apple.runningboard:assertion] Successfully acquired underlying assertion for [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.421 Df runningboardd[453:126169] [com.apple.runningboard:ttl] Acquiring assertion targeting [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] from originator [osservice<com.apple.coreservices.launchservicesd>:418] with description <RBSAssertionDescriptor| "foregroundApp:42556" ID:453-418-61473 target:42556 attributes:[
	<RBSDomainAttribute| domain:"com.apple.launchservicesd" name:"RoleUserInteractiveNonFocal" sourceEnvironment:"(null)">
	]>
2026-11-05 20:01:12.421 Df runningboardd[453:126169] [com.apple.runningboard:ttl] Assertion 453-418-61473 (target:[app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]) will be created as active
2026-11-05 20:01:12.421 Df runningboardd[453:126160] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring jetsam update because this process is not memory-managed
2026-11-05 20:01:12.421 Df runningboardd[453:126160] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring suspend because this process is not lifecycle managed
2026-11-05 20:01:12.421 Df runningboardd[453:126160] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring GPU update because this process is not GPU managed
2026-11-05 20:01:12.421 Df runningboardd[453:126160] [com.apple.runningboard:process] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] Ignoring memory limit update because this process is not memory-managed
2026-11-05 20:01:12.422 Df runningboardd[453:126169] [com.apple.runningboard:monitor] Calculated state for app<application.org.mozilla.firefox.108730838.108758807(501)>: running-active (role: UserInteractive) (endowments: <private>)
2026-11-05 20:01:12.422 Df CoreServicesUIAgent[716:126162] [com.apple.processmanager:front-35286506] LAUNCH: 0x0-0x3ac3ac org.mozilla.firefox starting stopped process.
2026-11-05 20:01:12.423 Df loginwindow[450:101c] [com.apple.loginwindow.logging:Standard] -[Application _updateInformationInternal] | Got App URL: file:///nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/
2026-11-05 20:01:12.423 Df loginwindow[450:101c] [com.apple.loginwindow.logging:Standard] -[Application setState:] | enter: <Application: 0x79afcd0e40: Firefox> state 2
2026-11-05 20:01:12.423 Df loginwindow[450:101c] [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationReady:] | App: Firefox, ready, updating active tracking timer
2026-11-05 20:01:12.423 Df loginwindow[450:101c] [com.apple.loginwindow.logging:Standard] -[ApplicationManager checkInAppContext:eventData:] | ApplicationManager: Checked in app : Firefox
2026-11-05 20:01:12.428 Df runningboardd[453:126169] [com.apple.runningboard:ttl] Invalidating assertion 453-716-61471 (target:app<application.org.mozilla.firefox.108730838.108758807(501)>) from originator [osservice<com.apple.coreservices.uiagent(501)>:716]
2026-11-05 20:01:12.429 Df gamepolicyd[594:1260b7] [com.apple.runningboard:monitor] Received state update for 42556 (app<application.org.mozilla.firefox.108730838.108758807(501)>, running-active-NotVisible
2026-11-05 20:01:12.433 Df distnoted[684:12425a] [com.apple.distnoted:diagnostic] register name: com.apple.sharedfilelist.change object: com.apple.LSSharedFileList.ApplicationRecentDocuments/org.mozilla.firefox token: 9700000024 pid: 745
2026-11-05 20:01:12.445 A  amfid[393:125dbd] (Security) SecKeyVerifySignature
2026-11-05 20:01:12.445 A  amfid[393:125dbd] (Security) SecKeyVerifySignature
2026-11-05 20:01:12.445 A  amfid[393:125dbd] (Security) SecTrustEvaluateIfNecessary
2026-11-05 20:01:12.448 A  amfid[393:125dbd] (Security) SecKeyVerifySignature
2026-11-05 20:01:12.449 A  amfid[393:125dbd] (Security) SecTrustEvaluateIfNecessary
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 A  amfid[393:125dbd] (Security) SecTrustCopyAppleTrustAnchors
2026-11-05 20:01:12.450 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.450 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.450 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.450 E  amfid[393:125dbd] [com.apple.MobileFileIntegrity.framework:default] Code failed basic validity check (error: -67030): Error Domain=NSOSStatusErrorDomain Code=-67030 UserInfo={SecCSArchitecture=<private>}
2026-11-05 20:01:12.451 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.451 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.451 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.451 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.451 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.451 Df amfid[393:125dbd] [com.apple.securityd:security_exception] MacOS error: -67030
2026-11-05 20:01:12.451 Df amfid[393:125dbd] /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old not valid: Error Domain=AppleMobileFileIntegrityError Code=-420 "The signature on the file is invalid" UserInfo={NSURL=file:///nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old, NSLocalizedDescription=The signature on the file is invalid}
2026-11-05 20:01:12.451 Df kernel[0:126170] (AppleMobileFileIntegrity) AMFI: code signature validation failed.
2026-11-05 20:01:12.451 Df kernel[0:126170] (AppleMobileFileIntegrity) AMFI: When validating /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old:
  Code has restricted entitlements, but the validation of its code signature failed.
Unsatisfied Entitlements:
2026-11-05 20:01:12.451 Df kernel[0:126170] mac_vnode_check_signature: /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old: code signature validation failed fatally: When validating /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old:
  Code has restricted entitlements, but the validation of its code signature failed.
Unsatisfied Entitlements:
2026-11-05 20:01:12.451 Df kernel[0:126170] validation of code signature failed through MACF policy: 1
2026-11-05 20:01:12.451 Df kernel[0:126170] proc 42556: load code signature error 4 for file ".firefox-old"
2026-11-05 20:01:12.452 Df kernel[0:12617e] (AppleSystemPolicy) ASP: Unable to apply provenance sandbox: 268451845, 42556, /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old
2026-11-05 20:01:12.452 Df kernel[0:12617e] (AppleSystemPolicy) ASP: Unable to apply provenance sandbox: 268451845, 42556, /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/Contents/MacOS/.firefox-old
2026-11-05 20:01:12.452 Df launchd[1:12606e] [gui/501 [100020]:] service inactive: application.org.mozilla.firefox.108730838.108758807
2026-11-05 20:01:12.452 E  syspolicyd[485:12606c] [com.apple.syspolicy.exec:default] Unable to initialize qtn_proc: 3
2026-11-05 20:01:12.452 E  syspolicyd[485:12606c] [com.apple.syspolicy.exec:default] Unable to initialize qtn_proc: 3
2026-11-05 20:01:12.452 E  syspolicyd[485:12606c] [com.apple.syspolicy.exec:default] dispatch_mig_server returned 268435459
2026-11-05 20:01:12.452 E  syspolicyd[485:12606c] [com.apple.syspolicy.exec:default] Unable to initialize qtn_proc: 3
2026-11-05 20:01:12.452 E  syspolicyd[485:12606c] [com.apple.syspolicy.exec:default] Unable to initialize qtn_proc: 3
2026-11-05 20:01:12.452 E  syspolicyd[485:12606c] [com.apple.syspolicy.exec:default] dispatch_mig_server returned 268435459
2026-11-05 20:01:12.452 Df runningboardd[453:12616a] [com.apple.runningboard:ttl] [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556] termination reported by launchd (9, 8, 9)
2026-11-05 20:01:12.452 Df runningboardd[453:12616a] [com.apple.runningboard:process] Removing process: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.453 Df runningboardd[453:12616a] [com.apple.runningboard:job] Removing launch job for: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.453 Df launchd[1:126069] [gui/501 [100020]:] removing service: application.org.mozilla.firefox.108730838.108758807
2026-11-05 20:01:12.453 Df runningboardd[453:12616a] [com.apple.runningboard:job] Removed job for [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.453 Df runningboardd[453:12616a] [com.apple.runningboard:process] Removing assertions for terminated process: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.455 Df runningboardd[453:126160] [com.apple.runningboard:monitor] Calculated state for app<application.org.mozilla.firefox.108730838.108758807(501)>: none (role: None) (endowments: (null))
2026-11-05 20:01:12.455 Df runningboardd[453:126160] [com.apple.runningboard:monitor] Calculated state for app<application.org.mozilla.firefox.108730838.108758807(501)>: none (role: None) (endowments: (null))
2026-11-05 20:01:12.457 Df launchservicesd[418:125d04] [com.apple.runningboard:process] Hit the server for a process handle f00fdb40000a63c that resolved to: [app<application.org.mozilla.firefox.108730838.108758807(501)>:42556]
2026-11-05 20:01:12.457 Df gamepolicyd[594:1260b7] [com.apple.runningboard:monitor] Received state update for 42556 (app<application.org.mozilla.firefox.108730838.108758807(501)>, none-NotVisible
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:AppExit] -[ApplicationManager handleCASEvent:withData:] | CAS notification for appDeath for org.mozilla.firefox with asn: LSASN:{0x0-0x3ac3ac} for bundle path: /nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app with URL: file:///nix/store/wm7pswvy8pnwdql71gz71ffka5yl55xp-firefox-bin-159.0/Applications/Firefox.app/
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:Standard] -[Application setState:] | enter: <Application: 0x79afcd0e40: Firefox> state 3
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | for app:Firefox, _appTrackingState = 2
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | App: Firefox, quit, updating active tracking timer
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:Standard] -[Application setState:] | enter: <Application: 0x79afcd0e40: Firefox> state 4
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | for app:Firefox, _appTrackingState = 2
2026-11-05 20:01:12.462 Df loginwindow[450:101c] [com.apple.loginwindow.logging:TAL] -[PersistentAppsSupport applicationQuit:] | App: Firefox, quit, updating active tracking timer
2026-11-05 20:01:12.483 E  runningboardd[453:126169] [com.apple.runningboard:general] RBSStateCapture remove item called for untracked item 453-716-61471 (target:app<application.org.mozilla.firefox.108730838.108758807(501)>)
```
### System metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.96.0
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: signed-caches, gc
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/dinckelman/.config/nix/nix.conf:/Users/dinckelman/.nix-profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/dinckelman/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zk21qywf0bbhiz76vyx1gj3v7zqvg065-lix-2.96.0/share`
 - nixpkgs: `/nix/store/p7yx739q7ips4f9a1a26k509id1kd85i-source`
```
### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@taku0 @lovesegfault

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
GitHub: https://github.com/NixOS/nixpkgs/issues/583738
