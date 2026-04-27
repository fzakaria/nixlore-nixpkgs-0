From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openbao: declarative plugin does not work well with NixOS
Date: Mon, 27 Apr 2026 02:15:32 +0000
Message-ID: <513847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513847
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

I attempted to package OpenBao's [officially maintained but out of core tree plugins](https://github.com/openbao/openbao-plugins), however plugins living in `/nix/store` and linked into `pkgs.buildEnv` prepared directory are rejected, which fails `bao operator init` by having the vault set up but prematurely terminated before giving you unseal keys and root token. It probably fails elsewhere on established server.

### Steps to reproduce

```nix
{ self, pkgs, ... }:
{
  services.openbao =
    let
      plugin-secrets-aws = self.packages.x86_64-linux.openbao-plugins-secrets-aws;
      plugin_dir = pkgs.buildEnv {
        name = "openbao-plugins";
        paths = [ plugin-secrets-aws ];
      };
    in
    {
      settings = {
        plugin = [
          {
            secret.aws = {
              command = plugin-secrets-aws.meta.mainProgram;
              version = "v${plugin-secrets-aws.version}";
              binary_name = plugin-secrets-aws.meta.mainProgram;
              sha256sum = "d7ef575a9a2cee1717371832633b0b3ed301cf3e450e50720d0d378f82f57609";
            };
          }
        ];
        plugin_directory = "${plugin_dir}/bin";
        plugin_auto_download = false;
        plugin_auto_register = true;
      };
    };
}
```

### Expected behaviour

Declarative plugins works for scenario described above.

### Screenshots

_No response_

### Relevant log output

```console
bao[1826]: 2026-04-25T02:37:18.655+0800 [INFO]  storage.raft: creating Raft: config="&raft.Config{...}"
bao[1826]: 2026-04-25T02:37:18.655+0800 [INFO]  storage.raft: initial configuration: index=1 servers="[{Suffrage:Voter ID:5ef7cda2-16f9-0798-575b-994f024c2c59 Address:...}]"
bao[1826]: 2026-04-25T02:37:18.655+0800 [INFO]  storage.raft: entering follower state: follower="Node at 5ef7cda2-16f9-0798-575b-994f024c2c59 [Follower]" leader-address= leader-id=
bao[1826]: 2026-04-25T02:37:20.688+0800 [INFO]  core: security barrier not initialized
bao[1826]: 2026-04-25T02:37:27.981+0800 [WARN]  storage.raft: heartbeat timeout reached, starting election: last-leader-addr= last-leader-id=
bao[1826]: 2026-04-25T02:37:27.981+0800 [INFO]  storage.raft: entering candidate state: node="Node at 5ef7cda2-16f9-0798-575b-994f024c2c59 [Candidate]" term=2
bao[1826]: 2026-04-25T02:37:27.981+0800 [INFO]  storage.raft: pre-vote successful, starting election: term=2 tally=1 refused=0 votesNeeded=1
bao[1826]: 2026-04-25T02:37:27.983+0800 [INFO]  storage.raft: election won: term=2 tally=1
bao[1826]: 2026-04-25T02:37:27.983+0800 [INFO]  storage.raft: entering leader state: leader="Node at 5ef7cda2-16f9-0798-575b-994f024c2c59 [Leader]"
bao[1826]: 2026-04-25T02:37:27.989+0800 [INFO]  core: security barrier not initialized
bao[1826]: 2026-04-25T02:37:27.990+0800 [INFO]  core: acquired HA initialization lock
bao[1826]: 2026-04-25T02:37:27.990+0800 [INFO]  core: attempting to join possible raft leader node: leader_addr=...
bao[1826]: 2026-04-25T02:37:27.990+0800 [INFO]  core: attempting to join possible raft leader node: leader_addr=...
bao[1826]: 2026-04-25T02:37:27.990+0800 [INFO]  core: attempting to join possible raft leader node: leader_addr=...
bao[1826]: 2026-04-25T02:37:27.994+0800 [INFO]  core: security barrier initialized: stored=1 shares=3 threshold=3
bao[1826]: 2026-04-25T02:37:28.009+0800 [INFO]  core: post-unseal setup starting
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: loaded wrapping token key
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: upgrading plugin information: plugins=[]
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: successfully setup plugin catalog: plugin-directory=/nix/store/r6qjll2ammslgdz94wnqsnvcvivkjgw3-openbao-plugins/bin
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core.oci-plugins: skipping OCI plugin downloading
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core.oci-plugins: starting OCI plugin registration
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: registering new declarative plugin: name=aws type=secret version=0.3.0-beta20260326 sha256=...
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core.oci-plugins: OCI plugin registration completed
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: pre-seal teardown starting
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: stopping raft active node
bao[1826]: 2026-04-25T02:37:28.011+0800 [INFO]  core: pre-seal teardown complete
bao[1826]: 2026-04-25T02:37:28.011+0800 [ERROR] core: post-unseal setup failed during init: error="failed to register OCI plugins: [plugin 0 (name: aws / type: secret)]: failed to register new plugin: cannot execute files outside of configured plugin directory"
bao[1826]: 2026-04-25T02:37:28.011+0800 [ERROR] core: failed to unlock initialization lock: error="cannot find peer"
```

### Additional context

~~I'm getting my PR ready.~~

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.81, NixOS, 25.11 (Xantusia), 25.11.20260413.7e495b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `7e495b747b51f95ae15e74377c5ce1fe69c1765f`

### Notify maintainers

@brianmay @emilylange 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/513847
