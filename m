From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchPnpmDeps: fix reproducibility of pnpm v11 store index
Date: Thu, 28 May 2026 13:05:48 +0000
Message-ID: <522703.c4564243623@nixpkgs.nixlore.dev>
In-Reply-To: <522703@nixpkgs.nixlore.dev>
References: <522703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522703#issuecomment-4564243623
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:face_exhaling: spent the last 1 hr bisecting now ^^

Seems https://github.com/NixOS/nixpkgs/pull/505103 is the actual source of the breakage.

As per my comment there this is an architectural problem of complex fod-fetchers. Any change of the build-script can lead to new output hashes.
I think its better to add invalidation mechanism on every build-script change rather than breaking silently.
