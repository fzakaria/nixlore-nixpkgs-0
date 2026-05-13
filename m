From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: cannot use custom updater endpoints
Date: Wed, 13 May 2026 21:22:34 +0000
Message-ID: <519923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519923
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

After the merge of #507728 i am no longer able to use custom updater endpoints within the discord settings.json.

Discord claims to check the updater endpoint but never actually uses it in any way as far as I can tell. I am using the custom update endpoint [sheltupdate](https://shelter.uwu.network/install) as it allows me to bundle a more up to date version of vencord with my discord install.

The relevant bug report at their [own repo](https://github.com/uwu/sheltupdate/issues/18) leads me to believe its an issue with our derivation, as the maintainer of sheltupdate does not seem to face the same problem as me.

### Steps to reproduce

1. install discord from nixpkgs.
2. modify your discord settings at `~/.config/discord/settings.json`, replacing it with the below:
```json
{
  "SKIP_HOST_UPDATE": true,
  "openH264Enabled": true,
  "BACKGROUND_COLOR": "#121214",
  "offloadAdmControls": true,
  "UPDATE_ENDPOINT": "https://inject.shelter.uwu.network/shelter",
  "NEW_UPDATE_ENDPOINT": "https://inject.shelter.uwu.network/shelter/",
  "chromiumSwitches": {}
}
```
3. attempt to launch discord, and notice that shelter is not loaded in any way.

### Expected behaviour

It's expected that shelter should be loaded and its settings should be available in the discord settings page, however no sign of shelter being enabled is seen. I also attempted the other endpoints, like vencord and equicord without success.

### Screenshots

_No response_

### Relevant log output
```console
Discord 1.0.137
App ready
(node:294421) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
(Use `discord --trace-deprecation ...` to show where the warning was created)
Starting app.
Starting updater.
5/13/2026, 9:42:48 PM GMT+1 [Modules] Modules initializing
5/13/2026, 9:42:48 PM GMT+1 [Modules] Distribution: remote
5/13/2026, 9:42:48 PM GMT+1 [Modules] Host updates: disabled
5/13/2026, 9:42:48 PM GMT+1 [Modules] Module updates: enabled
5/13/2026, 9:42:48 PM GMT+1 [Modules] Module install path: /home/faaris/.config/discord/1.0.137/modules
5/13/2026, 9:42:48 PM GMT+1 [Modules] Module installed file path: /home/faaris/.config/discord/1.0.137/modules/installed.json
5/13/2026, 9:42:48 PM GMT+1 [Modules] Module download path: /home/faaris/.config/discord/1.0.137/modules/pending
splashScreen.initSplash(false)
blackbox: 5/13/2026, 9:42:48 PM GMT+1 0 

----------------------------------------------
blackbox: 5/13/2026, 9:42:48 PM GMT+1 1 Discord starting: {"newUpdater":true,"releaseChannel":"stable","sentryDist":"stable-linux-x64","sentryRelease":"discord-desktop-3d62416eb8a36cef8fead5a94b899dc91ea1acb3","version":"1.0.137"}, modulepath: /home/faaris/.config/discord/module_data
blackbox: 5/13/2026, 9:42:48 PM GMT+1 2 ✅ webContents.created web1 ""
blackbox: 5/13/2026, 9:42:48 PM GMT+1 3 ✅ window.created win1 "discord"
(electron) 'console-message' arguments are deprecated and will be removed. Please use Event<WebContentsConsoleMessageEventParams> object instead.
21:42:48.715 › splashScreenPreload: signalReady
splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
5/13/2026, 9:42:48 PM GMT+1 [Modules] No updates to install
splashScreen: no-pending-updates
5/13/2026, 9:42:48 PM GMT+1 [Modules] Host is up to date.
5/13/2026, 9:42:48 PM GMT+1 [Modules] Checking for module updates at https://inject.shelter.uwu.network/shelter/modules/stable/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
21:42:48.732 › splashScreenPreload: onStateUpdate: {"status":"checking-for-updates"}
blackbox: 5/13/2026, 9:42:48 PM GMT+1 4 ✅ webContents.did-finish-load web1
5/13/2026, 9:42:49 PM GMT+1 [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
Optional module ./ElectronTestRpc was not included.
Clearing GPU cache...
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 5/13/2026, 9:42:49 PM GMT+1 5 ✅ webContents.created web2 ""
21:42:49.245 › splashScreenPreload: onStateUpdate: {"status":"launching"}
Clearing code cache...
blackbox: 5/13/2026, 9:42:49 PM GMT+1 6 ✅ window.created win2 "Discord"
[ConnectivityTester guso46] Sending DNS query: idt-guso46-mp4j0i44.loc-en-gb.chk-webapp.res-ok.dur-0.v1.dc-telemetry.net
21:42:49.673 › [FAST CONNECT] wss://gateway.discord.gg/?encoding=etf&v=9&compress=zstd-stream, encoding: etf, version: 9
blackbox: 5/13/2026, 9:42:49 PM GMT+1 7 ✅ webContents.did-finish-load web2
21:42:49.771 › [libdiscore] [experiment_manager] Loaded experiments from cache
21:42:49.814 › [libdiscore] [BlockedDomainsStore] Deserialized 42825 hashes, revision 2873
21:42:50.002 › Initializing voice engine with audio subsystem: standard
[2026-05-13 21:42:50.033] [info] Wayland idle manager initialized successfully
21:42:50.117 › [DatabaseManager] active user changed (now: 321614457623019520, was: null, was: undefined)
legacyModuleUpdater: installed-module discord_krisp 1 1 true
legacyModuleUpdater: installed-module discord_game_utils 1 1 true
21:42:50.214 › [default] [BUILD INFO] Release Channel: stable, Build Number: 543408, Version Hash: ddcdb40b9acd36de0ee65ba818777f6f4eae83df
21:42:50.231 › [CloudSyncUtils] CloudSync is not supported on this platform
legacyModuleUpdater: installed-module discord_rpc 1 1 true
21:42:50.360 › [default] [NATIVE INFO] host 1.0.137, modules: discord_cloudsync: 1, discord_desktop_core: 1, discord_dispatch: 1, discord_erlpack: 1, discord_game_utils: 1, discord_krisp: 1, discord_modules: 1, discord_rpc: 1, discord_spellcheck: 1, discord_utils: 1, discord_voice: 1, discord_zstd: 1, build: null
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
ipcMain.on(IPCEvents.APP_ASYNC_INDEX_TSX_LOADED) false false
splashScreen.pageReady
21:42:50.365 › [libdiscore] The answer for life the universe and everything is: 42
21:42:50.368 › [FAST CONNECT] sending identify
21:42:50.369 › [Spellchecker] sh is not a valid locale.
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
Main process startup timing:
|  index-init:                                     101.67
|  index-init-duration:                            141.23 (39.56)
|  bootstrap-gpuflags:                             140.26
|  bootstrap-gpuflags-duration:                    143.11 (2.85)
|  bootstrap-startapp:                             229.55
|  bootstrap-startupdate:                          230.50
|  bootstrap-startupdate-duration:                 1279.21 (1048.71)
|  splash-window-launch:                           242.67
|  splash-window-loadurl-duration:                 263.90 (21.23)
|  splash-window-duration:                         2517.02 (2274.35)
|  splash-screen-ready:                            771.42
|  splash-update-complete:                         1279.04
|  splash-launch-mainwindow:                       1279.12
|  bootstrap-coremodule-startup:                   1279.22
|  bootstrap-coremodule-startup-duration:          1298.88 (19.66)
|  coremodule-index-startup:                       1285.46
|  coremodule-index-startup-duration:              1298.87 (13.41)
|  mainscreen-launch-window:                       1295.74
|  mainscreen-launch-window-duration:              1316.47 (20.73)
|  mainscreen-launch-window-misc-setup:            1310.03
|  mainscreen-launch-window-misc-setup-duration:   1311.80 (1.77)
|  mainscreen-loadmainpage:                        1312.32
|  mainscreen-loadmainpage-duration:               2414.16 (1101.84)
|  splash-destroy-splashwindow:                    2416.77
|  bootstrap-coremodule-show-mainwin:              2416.88
blackbox: 5/13/2026, 9:42:50 PM GMT+1 8 window.close win1
blackbox: 5/13/2026, 9:42:50 PM GMT+1 9 webContents.destroyed web1
blackbox: 5/13/2026, 9:42:50 PM GMT+1 10 window.closed win1
21:42:50.675 › [MediaEngineStore] Failed to load Krisp module: Failed to setup Krisp module, error code: -3
21:42:50.678 › [AVError] AV error reported: noise-canceller-error {"underlyingError":"NoiseCancellerError.KRISP_INIT_ERROR_UNSIGNED"}
21:42:50.831 › [PostMessageTransport] Protocol error: event data should be an Array!
21:42:50.831 › [PostMessageTransport] Protocol error: event data should be an Array!
21:42:50.832 › [Spellchecker] Switching to en-GB (available)
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
21:42:50.854 › [RPCServer:WSS] Starting on 6463
mainScreen.UpdaterEvents: UPDATER_HISTORY_QUERY_AND_TRUNCATE
21:42:50.858 › [RPCServer:IPC] Starting on /run/user/1000/discord-ipc-0
21:42:50.859 › [MediaEngineStore] OpenH264 is ready [object Object]
21:42:50.964 › [ConnectionStore] Socket is reconnecting because of starting new session
21:42:50.965 › [GatewaySocket] .connect() called, new state is WILL_RECONNECT
21:42:50.965 › [GatewaySocket] Setting connection state to WILL_RECONNECT
21:42:50.965 › [GatewaySocket] Setting connection state to CONNECTING
21:42:50.965 › [GatewaySocket] [CONNECT] wss://gateway.discord.gg, encoding: etf, version: 9, compression: zstd-stream
21:42:50.965 › [GatewaySocket] [FAST CONNECT] successfully took over websocket, state: [object Object]
21:42:50.965 › [GatewaySocket] [CONNECTED] wss://gateway.discord.gg/?encoding=etf&v=9&compress=zstd-stream in 0 ms
21:42:50.965 › [ConnectionStore] handleIdentify called [object Object]
21:42:50.965 › [GatewaySocket] Setting connection state to IDENTIFYING
21:42:50.966 › [GatewaySocket] [IDENTIFY, fast-connect]
21:42:50.966 › [GatewaySocket] [HELLO] via 
gateway-prd-arm-us-east1-d-kqc4: 0, heartbeat interval: 41250, took 1 ms
21:42:50.996 › [MediaEngineStore] OpenH264 cleanup [object Object]
21:42:51.235 › [GatewaySocket] [READY] took 270ms, as 1ec9f5129a39d08edc6feef9d7655acc
21:42:51.235 › [GatewaySocket] 
gateway-prd-arm-us-east1-d-kqc4: 378.286
|  id_created: 2.14
|  session_lookup_time: 0.357
|  session_lookup_finished: 0.011
|  sessions-prd-gcp-us-east1-d-158: 357.106
|  |  start_session: 296.188
|  |  |  prd-rpc-5858c9fb7f-fl7qq: 185.241
|  |  |  |  get_user: 7.017
|  |  |  |  get_guilds: 66.564
|  |  |  |  user_settings_proto: 0.057
|  |  |  |  relationships: 33.61
|  |  |  |  game_relationships: 0.005
|  |  |  |  friend_suggestion: 0.043
|  |  |  |  connections: 0.231
|  |  |  |  serialized_read_states: 0.009
|  |  |  |  send_scheduled_deletion_message: 0.014
|  |  |  |  sanitize_premium_perks: 0.002
|  |  |  |  guild_join_requests: 0.001
|  |  |  |  user_guild_settings: 0.001
|  |  |  |  serialized_private_channels: 0.001
|  |  |  |  user_segments: 2.853
|  |  |  |  game_invites: 0.013
|  |  |  |  blocker_ids: 0.002
|  |  |  |  affine_user_ids: 0.012
|  |  |  |  experiments: 52.258
|  |  |  |  required_action: 0.013
|  |  |  |  authorized_ip_coro: 0.003
|  |  |  |  pending_payments: 8.757
|  |  |  |  apex_experiments: 76.729
|  |  |  |  sessions_experiments: 0.005
|  |  |  |  played_application_ids: 0.008
|  |  |  |  linked_users: 0.002
|  |  |  |  ad_personalization_toggles_disabled: 0.004
|  |  |  |  regional_feature_config: 0.003
|  |  starting_guild_connect: 0.143
|  |  presence_started: 0.369
|  |  guilds_started: 2.551
|  |  lobbies_started: 0.002
|  |  guilds_connect: 51.602
|  |  presence_connect: 0
|  |  connect_finished: 52.024
|  |  build_ready: 5.262
|  |  clean_ready: 0.003
|  |  optimize_ready: 0.467
|  |  split_ready: 0.075
21:42:51.235 › [GatewaySocket] Setting connection state to SESSION_ESTABLISHED
21:42:51.235 › [GatewaySocket] Updating resume url to wss://gateway-us-east1-d.discord.gg
21:42:51.280 › [Flux] Dispatching CONNECTION_OPEN
21:42:51.284 › [AuthenticationStore] handleConnectionOpen called [object Object]
21:42:51.286 › [DatabaseManager] removing database (user: 321614457623019520, database: undefined)
21:42:51.286 › [DatabaseManager] added database (321614457623019520 → null)
21:42:51.296 › [NativeDispatchUtils] Tried getting Dispatch instance before instantiated
21:42:51.367 › [MessageActionCreators] Fetching messages for 1070436481912549497 between undefined and undefined. jump={"jumpType":"ANIMATED"}
21:42:51.372 › [OverlayRenderStore] setOverlayEnabled: not supported
21:42:51.682 › [MessageActionCreators] Fetched 10 messages for 1070436481912549497 isBefore:false isAfter:false
21:42:51.682 › [ChannelMessages] loadComplete: resetting state for channelId=1070436481912549497, sending.length=0
21:42:51.684 › [GatewaySocket] [READY_SUPPLEMENTAL] took 720ms
21:42:51.684 › [GatewaySocket] Setting connection state to SESSION_ESTABLISHED
mainScreen.UpdaterEvents: CHECK_FOR_UPDATES UPDATE_NOT_AVAILABLE
5/13/2026, 9:42:53 PM GMT+1 [Modules] Host is up to date.
5/13/2026, 9:42:53 PM GMT+1 [Modules] Checking for module updates at https://inject.shelter.uwu.network/shelter/modules/stable/versions.json
21:42:53.766 › [OverlayKeybindExperimentManager] Experiments initializing...
21:42:53.788 › [OverlayKeybindExperimentManager] Experiments initialized
21:42:53.791 › [libdiscore] [Cache] Set cache for key: experiments_snapshot
5/13/2026, 9:42:53 PM GMT+1 [Modules] No module updates available.
legacyModuleUpdater: update-check-finished
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.4-xanmod1, NixOhEss, 26.05 (Yarara), 26.05.20260513.13c1852`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/y778kz293p8mm2za75ndah3cblq1z1rk-source`

### Notify maintainers

notifying @FlameFlag for work on the PR which caused the problems.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519923
