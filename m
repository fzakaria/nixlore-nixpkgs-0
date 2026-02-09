From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] happy-coder: 0.11.2 -> 0.13.0
Date: Mon, 09 Feb 2026 08:08:50 +0000
Message-ID: <488591.c3869994716@nixpkgs.nixlore.dev>
In-Reply-To: <488591@nixpkgs.nixlore.dev>
References: <488591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488591#issuecomment-3869994716
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x86_64-linux failure is a transient npm registry issue — the CI runner got a different tarball for `@esbuild/android-arm-0.25.9.tgz` than what npm currently serves. This is a known issue with esbuild platform-specific packages being republished.

Refetching locally produces the same `yarnOfflineCache` hash (`sha256-DlUUAj5b47KFhUBsftLjxYJJxyCxW9/xfp3WUCCClDY=`), and the build succeeds on all other platforms (aarch64-linux, x86_64-darwin, aarch64-darwin). A re-run of the CI check should pass.
