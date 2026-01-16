From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mautrix-meta: Unable to login to synapse
Date: Fri, 16 Jan 2026 08:14:44 +0000
Message-ID: <480628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480628
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Since the update to Mautrix Meta: 25.12, mautrix-meta-instagram fail to register to my matrix-synapse server.
I bisected my flake and I have the issue since https://github.com/hatch01/flake/commit/e0ae233be1f75d6d3df4c27d97deff096d6e6f30 which is a flake update that updates nixpkgs, which updates mautrix-meta from 0.5.3 to 25.12.

I am not sure at all that this is a nixpkgs problem.
Is there anyone facing the same issue as me?

### Steps to reproduce

Set up mautrix-meta-instagram and mautrix-synapse :
https://github.com/hatch01/flake/blob/main/apps/matrix/default.nix
https://github.com/hatch01/flake/blob/main/apps/matrix/instagram.nix

### Expected behaviour

Mautrix meta instagram login to matrix-synapse

### Screenshots

_No response_

### Relevant log output
```console
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Initializing bridge built_at=0001-01-01T00:00:00Z go_version=go1.25.5 name=mautrix-meta version=0.5.3+dev.unknown
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Starting bridge
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Database is up to date current_version=25 db_section=main latest_known_version=22 oldest_compatible_version=9
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Starting Matrix connector
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Database is up to date current_version=10 db_section=matrix_state latest_known_version=9 oldest_compatible_version=3
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Starting HTTP listener address=localhost:29320
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   INF Database is up to date current_version=18 db_section=crypto latest_known_version=17 oldest_compatible_version=15
janv. 16 09:10:31 jonquille mautrix-meta[3516222]:   FTL Failed to start bridge error="failed to start Matrix connector: failed to get supported login flows: M_UNRECOGNIZED (HTTP 404): Unrecognized request"



janv. 16 09:10:31 jonquille synapse[3498865]: synapse.access.http.8008: [GET-261] ::1 - 8008 - {@instagrambot:onyx.ovh} Processed request: 0.000sec/0.000sec (0.000sec, 0.000sec) (0.000sec/0.000sec/0) 378B 200 "GET /_matrix/client/versions?user_id=%40instagrambot%3Aonyx.ovh HTTP/1.1" "mautrix-meta/0.5.3+dev.unknown mautrix-go/v0.25.0 go/1.25.5" [0 dbevts]
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.access.http.8008: [GET-262] ::1 - 8008 - {@instagrambot:onyx.ovh} Processed request: 0.000sec/0.000sec (0.000sec, 0.000sec) (0.000sec/0.000sec/0) 73B 200 "GET /_matrix/client/v3/account/whoami?user_id=%40instagrambot%3Aonyx.ovh HTTP/1.1" "mautrix-meta/0.5.3+dev.unknown mautrix-go/v0.25.0 go/1.25.5" [0 dbevts]
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.http.client: [POST-263] Received response to POST http://localhost:29320/_matrix/app/v1/ping: 200
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.appservice.scheduler: [POST-263] instagram is not in recovery, not forcing retry
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.access.http.8008: [POST-263] ::1 - 8008 - {@instagrambot:onyx.ovh} Processed request: 0.303sec/0.000sec (0.001sec, 0.000sec) (0.000sec/0.000sec/0) 39B 200 "POST /_matrix/client/v1/appservice/instagram/ping?user_id=%40instagrambot%3Aonyx.ovh HTTP/1.1" "mautrix-meta/0.5.3+dev.unknown mautrix-go/v0.25.0 go/1.25.5" [0 dbevts]
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.access.http.8008: [GET-264] ::1 - 8008 - {@instagrambot:onyx.ovh} Processed request: 0.000sec/0.000sec (0.000sec, 0.000sec) (0.000sec/0.000sec/0) 46B 200 "GET /_matrix/client/v1/media/config?user_id=%40instagrambot%3Aonyx.ovh HTTP/1.1" "mautrix-meta/0.5.3+dev.unknown mautrix-go/v0.25.0 go/1.25.5" [0 dbevts]
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.http.server: [GET-265] <XForwardedForRequest at 0x7f271ab0a3a0 method='GET' uri='/_matrix/client/v3/login?user_id=%40instagrambot%3Aonyx.ovh' clientproto='HTTP/1.1' site='8008'> SynapseError: 404 - Unrecognized request
janv. 16 09:10:31 jonquille synapse[3498865]: synapse.access.http.8008: [GET-265] ::1 - 8008 - {None} Processed request: 0.000sec/0.000sec (0.000sec, 0.000sec) (0.000sec/0.000sec/0) 75B 404 "GET /_matrix/client/v3/login?user_id=%40instagrambot%3Aonyx.ovh HTTP/1.1" "mautrix-meta/0.5.3+dev.unknown mautrix-go/v0.25.0 go/1.25.5" [0 dbevts]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.64, NixOS, 26.05 (Yarara), 26.05.20260113.1412caf-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34pre20251217_b6add8dc`
 - nixpkgs: `/nix/store/xh9wfbn9d64hmavam66yhl5vmkp0wi87-source`

### Notify maintainers

@eyjhb
@sumnerevans

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480628
