From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-container-toolkit: Boot deadlock with udev and wait-for-nvidia-devices in 1.18.0
Date: Wed, 03 Dec 2025 17:14:38 +0000
Message-ID: <463645.c3607918780@nixpkgs.nixlore.dev>
In-Reply-To: <463645@nixpkgs.nixlore.dev>
References: <463645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463645#issuecomment-3607918780
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my end the deadlock still kind of exists.

```
Dec 04 00:53:14 (udev-worker)[2995]: nvidia: Spawned process '/nix/store/zf8qy81dsw1vqwgh9p9n2h40s1k0g2l1-systemd-258.2/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service'' [3180] is taking longer than 59s to complete.
Dec 04 00:53:14 (udev-worker)[3009]: nvidia: Spawned process '/nix/store/zf8qy81dsw1vqwgh9p9n2h40s1k0g2l1-systemd-258.2/bin/systemctl restart nvidia-container-toolkit-cdi-generator.service'' [3178] is taking longer than 59s to complete.
Dec 04 00:54:13 systemd[1]: systemd-udev-settle.service: Main process exited, code=exited, status=1/FAILURE
```

It's just that it no longer blocks boot because `systemd-udev-settle` has a timeout. 

* The log shows a udev worker ([2995]) spawned systemctl restart nvidia-container-toolkit-cdi-generator.service and it hung for over 59 seconds.
* This happened because systemctl restart blocks until the service starts.
* The service had After=systemd-udev-settle.service.
* `systemd-udev-settle.service` timed out (at 00:54:13) because it was waiting for worker [2995] to finish. Worker [2995] was waiting for the service. The service was waiting for udev-settle.

I had to workaround it with:

```nix
systemd.services.nvidia-container-toolkit-cdi-generator = {
  unitConfig.DefaultDependencies = false;
  after = lib.mkForce [ ];
};
```
