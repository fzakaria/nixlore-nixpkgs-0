From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rimsort: STEAMWORKS.__init__() got an unexpected keyword argument '_libs'
Date: Tue, 21 Apr 2026 05:23:37 +0000
Message-ID: <511982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511982
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Currently, any functionality based on using the steamworks library through SteamworksPy doesn't work, with an error getting output to stdout/stderr instead.

### Steps to reproduce

1. launch `rimsort` in a terminal
2. click "Download" in the top bar
3. click "Browse Workshop" in the drop down
4. click on a mod in the Workshop page that opens
5. click "Add to List"
6. click "Download mod(s) (Steam app)
7. observe error in stdout/stderr

### Expected behaviour

No error, mod gets downloaded.

### Screenshots

_No response_

### Relevant log output

```console
...

[_emit_steamworks_api_call][492] : Queuing 'subscribe' action for 1 mods via Steamworks API
[WARNING][2026-04-20 22:04:28][323162][Dummy-47][wrapper][run][368] : === SteamworksSubscriptionHandler START: action=subscribe, mods=1 ===
[WARNING][2026-04-20 22:04:28][323162][Dummy-47][wrapper][run][381] : Expected 1 callback(s)
[ERROR][2026-04-20 22:04:28][323162][Dummy-47][animations][run][148] : TypeError: STEAMWORKS.__init__() got an unexpected keyword argument '_libs'
Traceback (most recent call last):
  File "/nix/store/crazaj7ly1hkh0zqk353i41bnwvnhdiq-rimsort-1.0.73/lib/rimsort/app/models/animations.py", line 146, in run
    self.data = self.target()
                ~~~~~~~~~~~^^
  File "/nix/store/crazaj7ly1hkh0zqk353i41bnwvnhdiq-rimsort-1.0.73/lib/rimsort/app/views/main_content_panel.py", line 2484, in _do_steamworks_api_call
    handler.run()
    ~~~~~~~~~~~^^
  File "/nix/store/crazaj7ly1hkh0zqk353i41bnwvnhdiq-rimsort-1.0.73/lib/rimsort/app/utils/steam/steamworks/wrapper.py", line 383, in run
    steamworks_interface = SteamworksInterface(
        callbacks=True, callbacks_total=callbacks_total, _libs=self._libs
    )
  File "/nix/store/crazaj7ly1hkh0zqk353i41bnwvnhdiq-rimsort-1.0.73/lib/rimsort/app/utils/steam/steamworks/wrapper.py", line 116, in __init__
    self.steamworks = STEAMWORKS(_libs=_libs)
                      ~~~~~~~~~~^^^^^^^^^^^^^
TypeError: STEAMWORKS.__init__() got an unexpected keyword argument '_libs'
```

### Additional context

It appears Rimsort expects an older version of SteamworksPy (which is included as a submodule in the repo) that supports passing the steamworks library path when initializing as `_lib`, the upstream version of SteamworksPy doesn't allow that.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.12-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260414.4bd9165`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0d1kf07ph2ply64i1y247f9q2an9cw00-source`

### Notify maintainers


@weirdrock 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/511982
