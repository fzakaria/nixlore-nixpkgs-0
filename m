From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
Date: Sun, 23 Aug 2026 12:38:17 +0000
Message-ID: <554929.c5386037351@nixpkgs.nixlore.dev>
In-Reply-To: <554929@nixpkgs.nixlore.dev>
References: <554929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554929#issuecomment-5386037351
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fundamental problem is that modern KBuild sets `$(src)` to the correct directory, but since this build is so old the variable is not managed so it picks up the `$src` attribute value of the nix build, which is the `modsrc` store output.
