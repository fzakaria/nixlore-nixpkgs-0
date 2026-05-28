From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pipx
Date: Thu, 28 May 2026 21:49:05 +0000
Message-ID: <525124.c4568625374@nixpkgs.nixlore.dev>
In-Reply-To: <525124@nixpkgs.nixlore.dev>
References: <525124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525124#issuecomment-4568625374
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed this is a duplicate of https://github.com/NixOS/nixpkgs/issues/522307

> Even with (pipx.overrideAttrs (old: { doCheck = false; })) there is same error.

Should be `(pipx.overridePythonAttrs (old: { doCheck = false; }))`
Verified this builds on unstable, however there's also [an alternative](https://github.com/aftix/cfg/commit/d36664aa1c3936746a1f9c0a710f4c6e590a2718) that only disables the offending checks (also builds on unstable)
