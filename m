From: "camuward" <camuward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Sat, 17 Oct 2026 03:06:01 +0000
Message-ID: <571181.c6228847007@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#issuecomment-6228847007
X-GitHub-Login: camuward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy the unconditional `cat module.ko.cer` breaks any extraModulePackages that just copy the `.ko` to `$out` manually rather than using modules_install, which unfortunately seems to be how A LOT of them are packaged

indeed those should probably all be migrated to modules_install anyway but possibly worth filtering for cer's that exist to avoid immediate breakage? at least for systems that don't enforce module signatures
