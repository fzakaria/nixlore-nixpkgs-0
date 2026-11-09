From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: fix build
Date: Mon, 09 Nov 2026 09:51:06 +0000
Message-ID: <578975.c6737071042@nixpkgs.nixlore.dev>
In-Reply-To: <578975@nixpkgs.nixlore.dev>
References: <578975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578975#issuecomment-6737071042
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, so `patchelf` has been reverted to `v0.15.2` in `master`: 61a15beb37c81d99aba8837b87f5f160f886fa5b

This means the second part of this PR can be removed, since any new version bump will be to `v0.19.3` which fixes that issue. I suggest that we keep and merge the first part (removing the debug object) since (1) this is not needed and (2) it's unclear whether that will still break once the new `patchelf` is re-introduced.
