From: "DeevsDeevs" <DeevsDeevs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yabai: fails to dlopen/load due to missing LC_UUID
Date: Tue, 04 Aug 2026 21:07:02 +0000
Message-ID: <547323.c5184628933@nixpkgs.nixlore.dev>
In-Reply-To: <547323@nixpkgs.nixlore.dev>
References: <547323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547323#issuecomment-5184628933
X-GitHub-Login: DeevsDeevs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also reproduces on macOS 15.7.2 (24G317), aarch64-darwin, so it's not macOS 27 specific.

nixpkgs yabai 7.1.25 → otool -l … | grep -c LC_UUID = 0, addition never loads.
nixpkgs yabai 7.1.16 (rev a1bab9e, pre-3e76a1b13) → 2, works.
Upstream's own v7.1.25 release binary → 2.

Stock upstream yabai, no fork. Pinning to a1bab9e is a working stopgap.
