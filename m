From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-builder-vz: kernel crashes and vzvm spins all cores at 100% until killed
Date: Wed, 28 Oct 2026 00:38:27 +0000
Message-ID: <557576.c6457491767@nixpkgs.nixlore.dev>
In-Reply-To: <557576@nixpkgs.nixlore.dev>
References: <557576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/557576#issuecomment-6457491767
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually a bug in VZ.framework. We use .uncached mode for disk images, and it's known to corrupt disks: https://github.com/lima-vm/lima/pull/2026 On reboot, kernel modules are loaded from a corrupted disk image and then it's a matter of chance when an execution pointer will hit smth bad. The fix belongs to vzvm then.
