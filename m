From: "bcyran" <bcyran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cockpit-{files,machines,podman}: init packages
Date: Wed, 04 Mar 2026 19:18:24 +0000
Message-ID: <447043.c3999663138@nixpkgs.nixlore.dev>
In-Reply-To: <447043@nixpkgs.nixlore.dev>
References: <447043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447043#issuecomment-3999663138
X-GitHub-Login: bcyran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Here's my current situation:
- I'm honestly not sure what I did to make the "virtualization service (libvirt) is not active" message go away... but it's not there anymore.
- I don't see any difference when switching to the patched `libvirtd-dbus` version from your PR.
- The situation looks different depending on whether I have administrative access enabled or not:
   - When it's enabled then I just see a loading indicator upon entering the "virtual machines" page. Actually, this is true for most of the pages: logs, networking, accounts, services. All of this works with administrative access disabled.
   - When it's disabled I have see the virtual machine manager UI but I encounter errors when trying to actually create a VM.
- At first the error I encountered was "error: host does not support any virtualization options" but I managed to fix this by adding myself to the `kvm` group.
- Now the error is "error: failed to get emulator capabilities error: unsupported configuration: unable to find any emulator to serve '(null)' architecture".
