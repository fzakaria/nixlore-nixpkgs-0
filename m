From: "sinavir" <sinavir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/grist: gVisor error when using grist
Date: Tue, 29 Sep 2026 22:27:22 +0000
Message-ID: <567132.c5900290087@nixpkgs.nixlore.dev>
In-Reply-To: <567132@nixpkgs.nixlore.dev>
References: <567132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/567132#issuecomment-5900290087
X-GitHub-Login: sinavir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~It may be related to the fact that I have my `/` filesystem with the `noexec` option (`/nix` does not have `noexec` however)~ This still happens even when `/` does not have the `noexec` option

Do you have some hardening option which disable unpriviledged user namespaces ? gvisor uses them and grist distributes a patched version of gvisor which does not use them (because they want to run gvisor inside docker): https://github.com/gristlabs/gvisor
