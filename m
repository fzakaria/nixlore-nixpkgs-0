From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Fri, 06 Feb 2026 16:28:47 +0000
Message-ID: <478109.c3861345545@nixpkgs.nixlore.dev>
In-Reply-To: <478109@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#issuecomment-3861345545
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth:
> the application of a "root image" or something along those lines

As I understand it, images or pre-provisioned file system roots for containers only come into play once `systemd-nspawn` can start. What we ensure in the driver is a minimum of necessary preconditions (on the host, i. e. the sandbox, unless running interactively) to make it start successfully. We would have to overlay something like a minimum root filesystem onto the host file system before executing the container (via another layer of namespacing?). I don't know if this would be worth the effort?
