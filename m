From: "ashsystems" <ashsystems@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] discourse: 2026.7.1 -> 2026.8.0
Date: Sat, 19 Sep 2026 03:32:07 +0000
Message-ID: <556752.c5739018130@nixpkgs.nixlore.dev>
In-Reply-To: <556752@nixpkgs.nixlore.dev>
References: <556752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556752#issuecomment-5739018130
X-GitHub-Login: ashsystems
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

S3 was a red herring, and the image processing issues have been fixed. These were caused by the imagemagick policy.xml preventing interacting with files behind symlinks (at all, even if the link pointed to an allowed target) which is required, as the default path for files is in /nix/store and contains a symlink to the real data directory. This is sub-optimal because it makes the security policy more permissive, but given that it is contained within a process sandbox which restricts the file paths read/written anyway, the scope of the problem should be limited.
