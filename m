From: "grobo-chan" <grobo-chan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/libvirtd: Dependency failure for libvirt legacy monolithic daemon.
Date: Tue, 25 Aug 2026 04:10:31 +0000
Message-ID: <501336.c5404972715@nixpkgs.nixlore.dev>
In-Reply-To: <501336@nixpkgs.nixlore.dev>
References: <501336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501336#issuecomment-5404972715
X-GitHub-Login: grobo-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I FIXED IT, I JUST HAD TO DO SOME ODDLY SPECIFIC STUFF:
- Ensure `/etc/machine-id` is persisted properly
- Disable EVERYTHING related to libvirtd / qemu / virt-manager / etc.
- Run `sudo system-creds setup`
- Persist the newly generated `/var/lib/systemd/credential.secret` (Owned by root, 400 perms)
- Re-enable everything
