From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/podman: Create user `containers`
Date: Fri, 19 Sep 2025 21:34:55 +0000
Message-ID: <444449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444449
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `podman` rootful with `--userns=auto` (aka: [the recommended way](https://github.com/containers/podman/discussions/13728)), it requires a user `containers` to use the subuid range ([podman-run.1](https://docs.podman.io/en/latest/markdown/podman-run.1.html#userns-mode)). Currently, this is not created by default, leading to an error message:
```
ERRO[0002] Cannot find mappings for user "containers": no subuid ranges found for user "containers" in /etc/subuid 
Error: creating container storage: not enough unused IDs in user namespace
```
In my opinion, the module should create that user so that such invocations do not fail.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444449
