From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: containers of NixOS tests cannot ssh into another container
Date: Thu, 08 Oct 2026 10:09:44 +0000
Message-ID: <571668.c6057568321@nixpkgs.nixlore.dev>
In-Reply-To: <571668@nixpkgs.nixlore.dev>
References: <571668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571668#issuecomment-6057568321
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More info:

- You can still reproduce this issue if you remove `systemd.services.wait-ssh-to-remote` and then add `local.succeed("ssh remote true")` to the end of `testScript`.  This way, you get a quick test failure instead of timeout.  (I do not manage to get error logs this way though.)
- `nix build .#timeout` fails
- Interactive test passes
  - `nix build -L .#timeout.driverInteractive`
  - `sudo ./result/bin/nixos-test-driver`
  - `start_all()`
  - `local.wait_for_unit("default.target")`
  - `local.succeed("ssh remote true")`
