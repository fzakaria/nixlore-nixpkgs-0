From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Fri, 27 Feb 2026 21:55:24 +0000
Message-ID: <447043.c3975293838@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3975293838
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found your issue, in my testing I was logging in directly as the root user, but in the libvirt-dbus package it references the undefined `libvirt` group for non-root access, whereas the correct group on NixOS should be `libvirtd`. 

Here is the PR to fix it, please try it and let me know if it fixes it https://github.com/NixOS/nixpkgs/pull/494986
