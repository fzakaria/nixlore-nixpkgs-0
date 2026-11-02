From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tmp: add setting `boot.tmp.perUser`
Date: Mon, 02 Nov 2026 18:12:37 +0000
Message-ID: <572933.c6584678490@nixpkgs.nixlore.dev>
In-Reply-To: <572933@nixpkgs.nixlore.dev>
References: <572933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572933#issuecomment-6584678490
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have a "MozillaUpdateLock" file, and sometimes noctalia creates a folder in /tmp as well. Seems hardcoded https://github.com/search?q=repo%3Anoctalia-dev%2Fnoctalia+content%3A%22%2Ftmp%22&type=code

Looking at the source code noctalia also creates directories with insecure permissions (world-readable and world-writable). :/
I would probably advise against using it on multi-user machine at all, especially if user boundary is a security boundary.

Or you could PR changing `std::filesystem::path("/tmp")` to `std::filesystem::temp_directory_path`. I think the latter uses `$TMPDIR`. But not sure if this PAM method of setting `$TMPDIR` would work, maybe compositor will also be run without PAM? Not sure, you would have to check.
