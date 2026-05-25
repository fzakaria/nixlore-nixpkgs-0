From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nvidia: add suspend-then-hibernate systemd service
Date: Mon, 25 May 2026 08:47:02 +0000
Message-ID: <440422.c4532915002@nixpkgs.nixlore.dev>
In-Reply-To: <440422@nixpkgs.nixlore.dev>
References: <440422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440422#issuecomment-4532915002
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just throwing this here in for anyone who runs across this thread going forward:

If you are running an nvidia GPU which supports modern drivers (>= 595) note that the new [hardware.nvidia.powerManagement.kernelSuspendNotifier](https://search.nixos.org/options?channel=unstable&query=kernelSuspendNotifier#show=option%253Ahardware.nvidia.powerManagement.kernelSuspendNotifier) option will replace the systemd service entirely. It is automatically enabled if you meet the conditions, which are modern driver (>= 595) _and_ the open driver (which is the default). 

The fixes in this PR may still applicable for people running older GPUs which do not support the more modern drivers.
