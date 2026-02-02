From: "artur-sannikov" <artur-sannikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mattermost-api
Date: Mon, 02 Feb 2026 18:34:42 +0000
Message-ID: <486356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486356
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-build -A haskellPackages.matterhorn '<nixpkgs>'`

Hydra is unresponsive (500 Internal error), so I cannot the build.

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Building library for mattermost-api-90000.1.1...
[ 1 of 17] Compiling Network.Mattermost.Exceptions ( src/Network/Mattermost/Exceptions.hs, dist/build/Network/Mattermost/Exceptions.o, dist/build/Network/Mattermost/Exceptions.dyn_o )
[ 2 of 17] Compiling Network.Mattermost.Proxy ( src/Network/Mattermost/Proxy.hs, dist/build/Network/Mattermost/Proxy.o, dist/build/Network/Mattermost/Proxy.dyn_o )
[ 3 of 17] Compiling Network.Mattermost.TH ( src/Network/Mattermost/TH.hs, dist/build/Network/Mattermost/TH.o, dist/build/Network/Mattermost/TH.dyn_o )
[ 4 of 17] Compiling Network.Mattermost.Types.Base ( src/Network/Mattermost/Types/Base.hs, dist/build/Network/Mattermost/Types/Base.o, dist/build/Network/Mattermost/Types/Base.dyn_o )
[ 5 of 17] Compiling Network.Mattermost.Logging ( src/Network/Mattermost/Logging.hs, dist/build/Network/Mattermost/Logging.o, dist/build/Network/Mattermost/Logging.dyn_o )
[ 6 of 17] Compiling Network.Mattermost.Types.Config ( src/Network/Mattermost/Types/Config.hs, dist/build/Network/Mattermost/Types/Config.o, dist/build/Network/Mattermost/Types/Config.dyn_o )
[ 7 of 17] Compiling Network.Mattermost.Types.Internal ( src/Network/Mattermost/Types/Internal.hs, dist/build/Network/Mattermost/Types/Internal.o, dist/build/Network/Mattermost/Types/Internal.dyn_o )
src/Network/Mattermost/Types/Internal.hs:13:1: warning: [GHC-66111] [-Wunused-imports]
    The import of ‘Data.Monoid’ is redundant
      except perhaps to import instances from ‘Data.Monoid’
    To import instances alone, use: import Data.Monoid()
   |
13 | import Data.Monoid ((<>))
   | ^^^^^^^^^^^^^^^^^^^^^^^^^

[ 8 of 17] Compiling Network.Mattermost.Util ( src/Network/Mattermost/Util.hs, dist/build/Network/Mattermost/Util.o, dist/build/Network/Mattermost/Util.dyn_o )
src/Network/Mattermost/Util.hs:98:19: error: [GHC-83865]
    • Couldn't match expected type ‘TLSSettings’
                  with actual type ‘tls-2.1.8:Network.TLS.Parameters.Supported
                                    -> TLSSettings’
    • Probable cause: ‘TLSSettingsSimple’ is applied to too few arguments
      In the first argument of ‘Just’, namely
        ‘(TLSSettingsSimple (not requireTrustedCert) False False)’
      In the expression:
        Just (TLSSettingsSimple (not requireTrustedCert) False False)
      In a case alternative:
          ConnectHTTPS requireTrustedCert
            -> Just (TLSSettingsSimple (not requireTrustedCert) False False)
   |
98 |             Just (TLSSettingsSimple (not requireTrustedCert) False False)
   |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

[16 of 17] Compiling Paths_mattermost_api ( dist/build/autogen/Paths_mattermost_api.hs, dist/build/Paths_mattermost_api.o, dist/build/Paths_mattermost_api.dyn_o )
[17 of 17] Compiling Network.Mattermost.Version ( src/Network/Mattermost/Version.hs, dist/build/Network/Mattermost/Version.o, dist/build/Network/Mattermost/Version.dyn_o )
error: Cannot build '/nix/store/2rpzkw3qd16z5g4q6qhp840zsh1icgbx-mattermost-api-90000.1.1.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/ba0d25nhhlhn9b499ldzgm3rnzzs2i3d-mattermost-api-90000.1.1-doc
         /nix/store/xi01g9d66ljfb20xh75v11r1yq4mfnqd-mattermost-api-90000.1.1
       Last 25 log lines:
       >       except perhaps to import instances from ‘Data.Monoid’
       >     To import instances alone, use: import Data.Monoid()
       >    |
       > 13 | import Data.Monoid ((<>))
       >    | ^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > [ 8 of 17] Compiling Network.Mattermost.Util ( src/Network/Mattermost/Util.hs, dist/build/Network/Mattermost/Util.o, dist/build/Network/Mattermost/Util.dyn_o )
       > src/Network/Mattermost/Util.hs:98:19: error: [GHC-83865]
       >     • Couldn't match expected type ‘TLSSettings’
       >                   with actual type ‘tls-2.1.8:Network.TLS.Parameters.Supported
       >                                     -> TLSSettings’
       >     • Probable cause: ‘TLSSettingsSimple’ is applied to too few arguments
       >       In the first argument of ‘Just’, namely
       >         ‘(TLSSettingsSimple (not requireTrustedCert) False False)’
       >       In the expression:
       >         Just (TLSSettingsSimple (not requireTrustedCert) False False)
       >       In a case alternative:
       >           ConnectHTTPS requireTrustedCert
       >             -> Just (TLSSettingsSimple (not requireTrustedCert) False False)
       >    |
       > 98 |             Just (TLSSettingsSimple (not requireTrustedCert) False False)
       >    |                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >
       > [16 of 17] Compiling Paths_mattermost_api ( dist/build/autogen/Paths_mattermost_api.hs, dist/build/Paths_mattermost_api.o, dist/build/Paths_mattermost_api.dyn_o )
       > [17 of 17] Compiling Network.Mattermost.Version ( src/Network/Mattermost/Version.hs, dist/build/Network/Mattermost/Version.o, dist/build/Network/Mattermost/Version.dyn_o )
       For full logs, run:
         nix log /nix/store/2rpzkw3qd16z5g4q6qhp840zsh1icgbx-mattermost-api-90000.1.1.drv
error: Cannot build '/nix/store/adfb9187y3ni2v22zlcq84yhng869m84-matterhorn-90000.1.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5hfb7ai9jyry5zpgyf9vj523nykgc4rx-matterhorn-90000.1.1-doc
         /nix/store/5npq6h9gyllp8996fyc8vbgfs1mgkc4s-matterhorn-90000.1.1-data
         /nix/store/bbbvv3xdvpwappz9jpav8px8qlkywwmg-matterhorn-90000.1.1
```
### Additional context

I'm not familiar with Haskell at all, so I guess this should be reported to the upstream repo?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.5, NixOS, 26.05 (Yarara), 26.05.20260202.cb369ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/8rqf4w66r61rp58ffqnpjni2zlg4cyhs-source`

### Notify maintainers

The packages has no maintainers, but people with Haskell experience are welcome.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/486356
