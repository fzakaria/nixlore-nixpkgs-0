From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Tue, 03 Mar 2026 12:52:55 +0000
Message-ID: <478109.c3990817975@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-3990817975
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27
Thank you soo much for the deep digging with that cgroup-issue!

I am on Lix 2.93.3 with all the settings of your `nix.conf` snippet (had to add `use-cgroups = true` and `system-features = local builtin`—though I'm not sure what the last two do) and am puzzled that your minimal reproducer builds fine (I restarted `nix-daemon.service` just in case):

```console
$ nix-build -E 'with import ./. {}; runCommand "foo" { requiredSystemFeatures = ["uid-range"]; nativeBuildInputs = [ util-linux ]; } "mount -t cgroup2 none /sys/fs/cgroup; mkdir -p /sys/fs/cgroup/demo; touch $out"' --builders ''
/nix/store/p7widyj62cd0rad13f9bcs3iczjqk9q8-foo
```

Even though I don't think that should play a role, I am on systemd 258.2 and Linux kernel 6.12.67.

I agree that an implementation of Nix should not require builds to clean up after themselves for them to succeed.
If I build a sand-castle in a real-life sandbox I expect it to be razed to the ground by someone else eventually.
In that sense, thank you very much for raising this issue with the Lix project!
