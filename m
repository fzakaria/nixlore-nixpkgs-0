From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-pam: disable audit when cross-compiling from darwin
Date: Sat, 30 Aug 2025 19:21:50 +0000
Message-ID: <438635.c3239494521@nixpkgs.nixlore.dev>
In-Reply-To: <438635@nixpkgs.nixlore.dev>
References: <438635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438635#issuecomment-3239494521
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How does systemd deal with this? Running a local build, audit is the package that fails, but systemd pulls audit too:
https://github.com/NixOS/nixpkgs/blob/d7600c775f877cd87b4f5a831c28aa94137377aa/pkgs/os-specific/linux/systemd/default.nix#L96

The problem seems to be around here:
https://github.com/linux-audit/audit-userspace/blob/d0447a1baef6ba145c865cc4beda6d45af8f65bd/lib/Makefile.am#L145-L156
this fails, because linux headers are in `buildInputs` while this requires them on `nativeBuildInputs` (which doesn't work because linuxHeaders are unsupported on darwin...)
