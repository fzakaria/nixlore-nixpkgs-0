From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 15:53:11 +0000
Message-ID: <563922.rc4028015605@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4028015605
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-vm-shared-directories.nix b/nixos/tests/qemu-vm-shared-directories.nix
> @@ -0,0 +1,72 @@
> [...]
> +      start_all()
> +
> +      virtiofsd_procs = subprocess.check_output(["${pgrep}", "-af", "virtiofsd"]).decode()
> +
> +      with subtest("virtiofsd is invoked with the correct --cache flag for each policy"):
> +          for policy in ${with builtins; toJSON (attrNames config.nodes)}:
> +              assert f"--cache={policy}" in virtiofsd_procs, \
> +                  f"--cache={policy} not found in virtiofsd processes"

Testing philosophy nit, feel free to disgree and disregard:

This looks like testing an implementation detail to me. (Imagine in the future that we switch to using a config file, or an environment variable to configure virtiofsd.)

IMO, the subsequent tests are sufficient. I'd remove this subtest.
