From: "wfdewith" <wfdewith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.ansible-core: patch cli stub
Date: Mon, 02 Feb 2026 12:02:26 +0000
Message-ID: <486253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486253
X-GitHub-Login: wfdewith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ansible calls this stub via `sys.executable` (see [here](https://github.com/ansible/ansible/blob/29086acfa61f32a9e5b087abdaf4336330ab5456/lib/ansible/executor/task_executor.py#L1238-L1241)), which means that the Python dependencies are not available in this stub. This affects modules using the Ansible `network_cli` connection plugin and leads to errors such as:
```
TASK [Gathering Facts] ************************************************************************************
[ERROR]: Task failed: Traceback (most recent call last):
  File "/nix/store/ldqvz4jmyv5x9hbgi4zckyi39w06a309-python3.13-ansible-core-2.19.4/lib/python3.13/site-packages/ansible/cli/scripts/ansible_connection_cli_stub.py", line 19, in <module>
    from ansible import constants as C
ModuleNotFoundError: No module named 'ansible'

fatal: [host.name]: FAILED! => {
    "changed": false
}

MSG:

Task failed: Traceback (most recent call last):
  File "/nix/store/ldqvz4jmyv5x9hbgi4zckyi39w06a309-python3.13-ansible-core-2.19.4/lib/python3.13/site-packages/ansible/cli/scripts/ansible_connection_cli_stub.py", line 19, in <module>
    from ansible import constants as C
ModuleNotFoundError: No module named 'ansible'
```
With playbook:
```yaml
- name: Apply router configuration
  hosts: all
  vars:
    ansible_connection: network_cli
    ansible_network_os: vyos
    ansible_command_timeout: 180
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486253
base-commit: 0f99108328aeb440cee03e7aab2a29e2a676a63d
