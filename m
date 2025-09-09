From: "jkotran" <jkotran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ansible_2_17
Date: Tue, 09 Sep 2025 15:03:07 +0000
Message-ID: <441244.c3271132633@nixpkgs.nixlore.dev>
In-Reply-To: <441244@nixpkgs.nixlore.dev>
References: <441244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441244#issuecomment-3271132633
X-GitHub-Login: jkotran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: nix-shell -p ansible_2_17

**It doesn't build. I confirm your concern.**

Maybe try pipx until it's resolved:

1) Add pipx to your configuration.nix. Something like this:

  environment.systemPackages = with pkgs; [
    (python3.withPackages (ps:
      with ps; [
        pip
        pipx
      ]))

2) `nixos-rebuild switch`

3)

pipx install --include-deps ansible==10.1.0
pipx inject ansible ansible-lint
pipx inject ansible paramiko
pipx inject ansible ansible-pylibssh

4) Ensure that ~/.local/bin is in your $PATH ahead of the system binaries.

5) `ansible --version`

❯ ~/.local/bin/ansible --version
ansible [core 2.17.14]
  config file = None
  configured module search path = ['/Users/jkotran/.ansible/plugins/modules', '/usr/share/ansible/plugins/modules']
  ansible python module location = /Users/jkotran/.local/share/pipx/venvs/ansible/lib/python3.13/site-packages/ansible
  ansible collection location = /Users/jkotran/.ansible/collections:/usr/share/ansible/collections
  executable location = /Users/jkotran/.local/bin/ansible
  python version = 3.13.6 (main, Aug  6 2025, 13:05:20) [GCC 14.3.0] (/Users/jkotran/.local/share/pipx/venvs/ansible/bin/python)
  jinja version = 3.1.6
  libyaml = True
