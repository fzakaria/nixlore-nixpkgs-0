From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildKernelModule: init
Date: Sun, 21 Sep 2025 14:31:26 +0000
Message-ID: <443122.c3316032130@nixpkgs.nixlore.dev>
In-Reply-To: <443122@nixpkgs.nixlore.dev>
References: <443122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443122#issuecomment-3316032130
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s just a matter of writing `version = "${kernel.version}-1.2.3";` instead of `version = "1.2.3";`, right? I think we don’t need a full‐blown helper for that, if the only other thing it saves is `nativeBuildInputs = … ++ kernel.moduleBuildDependencies;`. That can contain a setup hook with Bash code to set the default parallelism and hardening flags.

In particular, I think that we’d still need to do something additional to make update scripts work anyway… I think `pname = "foo-${kernel.version}"; version = "1.2.3";` is likely to behave better for at least how `nix-update` works?

(I am also not sure how much it really matters to have the kernel version in the store path, if it causes issues, since it’s in the attribute path anyway. I suppose it is convenient when scanning over paths.)
