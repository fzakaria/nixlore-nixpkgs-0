From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Mon, 30 Mar 2026 00:31:48 +0000
Message-ID: <504588.c4151451590@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-4151451590
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yzhou216 Thanks for the follow-up!

Both points addressed:

1. **`stdenvNoCC`** — Changed. `stdenv` was only used for `hostPlatform.isLinux` platform detection; `buildRustPackage` provides its own CC via the hooks. Matches the pattern in http-nu, nu-lint, etc.

2. **`withGui ? stdenvNoCC.hostPlatform.isLinux`** — Changed. The GPU backend is a core feature, so enabling it by default on Linux (where it's supported) makes sense. The assert is kept as a safety net for macOS overrides.
