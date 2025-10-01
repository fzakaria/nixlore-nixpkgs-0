From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/slurm: different PlugStackConfig on different architectures
Date: Wed, 01 Oct 2025 10:43:55 +0000
Message-ID: <447698.c3355748367@nixpkgs.nixlore.dev>
In-Reply-To: <447698@nixpkgs.nixlore.dev>
References: <447698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447698#issuecomment-3355748367
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not convinced that this is a NixOS bug:

> All slurm nodes and the server must have identical config files. This includes the paths of the included configurations.

Is that actually the case? Yes, the config files need to provide the same config, but they do not need to be identical (?) What happens if you provide config files that differ only in the path to the plugin? Does `slurmd` refuse to start?

If Slurm really wants identical parts on all nodes, you can always create a symlink in a fixed local path that points to the respective store location.
