From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: use DT_RPATH for alsa-lib instead of LD_LIBRARY_PATH
Date: Tue, 06 Oct 2026 10:14:06 +0000
Message-ID: <569098.c6014098537@nixpkgs.nixlore.dev>
In-Reply-To: <569098@nixpkgs.nixlore.dev>
References: <569098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569098#issuecomment-6014098537
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, that's simpler. I switched the PR to your version and added you as co-author.

I checked that autoPatchelf really calls the patched patchelf from `nativeBuildInputs`: with it, `DT_VERDEF` matches `.gnu.version_d` on x86_64 and aarch64 (cross build, run under qemu). Without it the pointer goes stale and the aarch64 binary segfaults. I kept the stricter install check (`readelf -dW`, matching `(RPATH)`, no `grep -q` under pipefail); a build without `--force-rpath` fails it as intended.

Voice mode works on x86_64-linux with the new build.
