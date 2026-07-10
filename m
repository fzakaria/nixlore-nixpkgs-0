From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ONLYOFFICE DesktopEditors: updates
Date: Fri, 10 Jul 2026 14:57:20 +0000
Message-ID: <526315.c4936605880@nixpkgs.nixlore.dev>
In-Reply-To: <526315@nixpkgs.nixlore.dev>
References: <526315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526315#issuecomment-4936605880
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mio-19 unfortunately I wasn't able to reproduce your issue because I was unable to download the Microsoft fonts ISO.

However, based on experience, `cp` "permission denied" issues tend to happen when copying files from one /nix/store/ location to another. For example:

1. `cp /nix/store/abc/a.text /nix/store/def/a.text` creates the read-only file `/nix/store/def/a.text`. It's read-only because `cp` preserves the mode (rwx) of the source file.
2. `cp /nix/store/ghi/a.text /nix/store/def/a.text` attempts to overwrite `/nix/store/def/a.text` but fails because it's read-only.

With font packages, it would not be surprising if more than one package provides the same font file.

I updated this PR to use  `cp --update=none` so that if a file already exists, it's skipped, instead of attempting to overwrite it. Hopefully that will resolve the issue.
