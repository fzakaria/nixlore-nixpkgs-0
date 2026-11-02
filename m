From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Init phrog package and displayManager module
Date: Mon, 02 Nov 2026 11:39:56 +0000
Message-ID: <558022.rc4441921388@nixpkgs.nixlore.dev>
In-Reply-To: <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
References: <558022@nixpkgs.nixlore.dev> <558022.patch.b66898c24b18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558022#discussion_r4441921388
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/phrog.nix b/nixos/tests/phrog.nix
> @@ -0,0 +1,44 @@
> [...]
> +    machine.wait_until_succeeds("pgrep -f 'phrog.*tty1'")
> +    machine.screenshot("postboot")
> +
> +    with subtest("Log in as alice to river"):
> +      machine.sleep(5)
> +      machine.send_chars("1234\n")
> +      machine.wait_until_succeeds("pgrep -u alice river")
> +      machine.sleep(5)

Can we somehow get rid of this sleep? We need to somehow determine if river has fully started.
I tried something like
```python
machine.succeed("mkdir -p /home/alice/.config/river/")
machine.succeed(r"echo '#!/usr/bin/env bash\ntouch /run/river-ready\nexit 1' > /home/alice/.config/river/init")
machine.succeed("chmod a+x /home/alice/.config/river/init")
```
before typing in the password and then later checking for the file with
```python
machine.wait_for_file("/run/river-ready")
```
But that did not seem to work.

I also did not find a systemd unit where the service is running in, in order to check the systemd readyness state. Maybe I just didn't search for the right name. I don't know how Wayland sessions are run.

Any other ideas?
