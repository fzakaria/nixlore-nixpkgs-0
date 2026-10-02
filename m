From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] linuxPackages.nvidiaPackages.legacy_580: 580.173.02 -> 580.178.04
Date: Fri, 02 Oct 2026 21:52:36 +0000
Message-ID: <563993.c5962065476@nixpkgs.nixlore.dev>
In-Reply-To: <563993@nixpkgs.nixlore.dev>
References: <563993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563993#issuecomment-5962065476
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker the userspace libraries actively verify the version of the kernel module in use and switching the driver doesn't (usually) update the active kernel module. But it does immediately update the userspace libraries.

So after switching any use of the libraries in /run/hardware-driver will be unreliable. This check can be suppressed with an environment variable but presumably the API is unstable and this is why the check exists.

Functionally we'd need to decouple the userspace libraries from the current-system and instead couple it to the active module version to make this work.

The only (limited) exception is libcuda for the purposes of forward compatibility.
