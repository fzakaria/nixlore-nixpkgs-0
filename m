From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: journalctl spam
Date: Mon, 02 Feb 2026 05:22:40 +0000
Message-ID: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11) [EDIT: and Unstable (26.05)]

### Describe the bug

Running beeper normally (via e.g. the desktop app launcher) spams the journalctl logs as such (even when running in the background):
```
Feb 02 00:18:51 eabrnixos beeper[104549]: [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"sync_loop","since":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218902_a114361_y181_t232144_f318","device_list_changes":0,"to_device_events":0,"account_data":0,"joined_rooms":1,"invite_rooms":0,"leave_rooms":0,"next_batch":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218903_a114361_y181_t232144_f318","time":"2026-02-02T00:18:51.319508676-05:00","message":"Processing sync response"}
Feb 02 00:18:51 eabrnixos beeper[104549]: [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"sync_loop","since":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218902_a114361_y181_t232144_f318","bytes":543,"payload":{"since":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218902_a114361_y181_t232144_f318","rooms":1,"room_state_events":0,"room_timeline_events":0,"room_ephemeral_events":1,"room_account_data":0,"global_account_data":0},"time":"2026-02-02T00:18:51.320118002-05:00","message":"Dispatching Matrix sync payload to client"}
Feb 02 00:18:51 eabrnixos beeper[104549]: ⏳ Starting sync payload processing
Feb 02 00:18:51 eabrnixos beeper[104549]: [SyncProcessingStateManager] starting at 1770009531320
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] START, origin: sync
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] #2 START, timeline: false, historical: false, type: ephemeral, eventCount: 1
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] #2 m.receipt (<no id>) START
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] #2 applying receipt: {"$zhx_alTHJKCbq2-jL-fXvysavz7hudojdgjRI2vXDCg:beeper.local":{"m.read":{"@signal_02fddebe-8d7d-49b7-be31-bcf8adf71512:beeper.local":{"com.beeper.hs.order":196500,"ts":1770009531196}}}}
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] #2 m.receipt (<no id>) DONE in 34ms
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] #2 DONE in 34ms
Feb 02 00:18:51 eabrnixos beeper[104549]: [RoomSync][!8TNgRAbzaMIkVafsgH0K:beeper.local][1770009531320] DONE in 36ms
Feb 02 00:18:51 eabrnixos beeper[104549]: [SyncProcessingStateManager] idle
Feb 02 00:18:51 eabrnixos beeper[104549]: ⌛ Finished sync payload processing - took 36ms
Feb 02 00:18:51 eabrnixos beeper[104549]: [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"sync_loop","since":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218902_a114361_y181_t232144_f318","next_batch":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218903_a114361_y181_t232144_f318","server_time":3478.758091,"sdk_time":0.558262,"app_time":36.760897,"time":"2026-02-02T00:18:51.356847882-05:00","message":"Fetched and processed sync"}
Feb 02 00:18:51 eabrnixos beeper[104549]: [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"sync_loop","since":"s842071107_0_370100_857405702_1258284940_155766166_1982467570_215805683_0_0,e196519_r218903_a114361_y181_t232144_f318","filter":"{\"room\":{\"timeline\":{\"limit\":1000}}}","timeout":30000,"time":"2026-02-02T00:18:51.35984476-05:00","message":"Making sync request"}
Feb 02 00:19:00 eabrnixos Discord[63057]: 00:19:00.337 › [WindowVisibilityVideoManager] Incoming video enabled changed, incomingVideoEnabled = false
Feb 02 00:19:03 eabrnixos beeper[104549]: [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"decryption_loop","time":"2026-02-02T00:19:03.2417934-05:00","message":"Timeout elapsed, running loop"}
Feb 02 00:19:03 eabrnixos beeper[104549]: [SDK] {"level":"debug","component":"matrix","component":"client_loop","subcomponent":"sync_key_backup_loop","time":"2026-02-02T00:19:03.244647554-05:00","message":"Timeout elapsed, running loop"}
```
### Steps to reproduce

Include beeper in your system packages or home packages, launch beeper, and open `journalctl --follow`.

[EDIT: removed info about unstable breakage which was resolved by #484180. The logging issue persists on unstable.]

### Expected behaviour

Don't spam journalctl with debug logs :)
Presumably, this is due to an issue with the environment setup for beeper, and some DEBUG=0 flag can/should be passed.

### Screenshots

_No response_

### Relevant log output

See above

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.7, NixOS, 26.05 (Yarara), 26.05.20260126.bfc1b8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/12azrzlywd7jmsg1q9n4dpqqgb33p2wl-source`

### Notify maintainers

@jshcmpbll @edmundmiller @zh4ngx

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
GitHub: https://github.com/NixOS/nixpkgs/issues/486164
