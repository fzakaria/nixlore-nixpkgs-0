From: "programmerlexi" <programmerlexi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] limine: 11.4.1 -> 12.0.2, nixos/limine: update
Date: Sun, 26 Apr 2026 07:20:35 +0000
Message-ID: <513561.c4321517680@nixpkgs.nixlore.dev>
In-Reply-To: <513561@nixpkgs.nixlore.dev>
References: <513561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513561#issuecomment-4321517680
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently we always enroll checksum for config files, so it's impossible to `enableEditor` as it's enforced by Limine. If we add a `enrollConfigChecksum` option and set it to `false`, then we could allow `enableEditor`, but it could weaken Secure Boot.

We already have `enrollConfig`, which is forced to `true`, if secure boot is enabled. Disabling that option entirely misses the point of secure boot as you can just swap out the config file and kernels for different ones. This should be gated behind a `insecure` secure boot option.
