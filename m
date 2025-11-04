From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: bcachefs-tools
Date: Tue, 04 Nov 2025 10:50:36 +0000
Message-ID: <458071.c3485290593@nixpkgs.nixlore.dev>
In-Reply-To: <458071@nixpkgs.nixlore.dev>
References: <458071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458071#issuecomment-3485290593
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I haven't been able to reproduce this issue again. I don't see anything wrong with the `patchelf --shrink-rpath` logic. Perhaps patchelf failed due to some external reason (out of memory?), and then because https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/patchelf/setup-hook.sh#L18 has `|| true` this did not fail the build. I wonder if there's many ELF binaries that patchelf would 'legitimately' fail on?
