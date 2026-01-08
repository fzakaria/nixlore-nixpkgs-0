From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: 2.3.0 -> 2.3.4
Date: Thu, 08 Jan 2026 09:13:37 +0000
Message-ID: <477948.c3722929428@nixpkgs.nixlore.dev>
In-Reply-To: <477948@nixpkgs.nixlore.dev>
References: <477948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477948#issuecomment-3722929428
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason for the downgrade is the update script updates to the latest stable release and 2.3.0 is a pre-release.

I forgot to check that when merging https://github.com/NixOS/nixpkgs/pull/477422. When updating n8n (and most packages that have an update script) please use the maintainer script as a starting point next time. As a quick start `nix-shell maintainers/scripts/update.nix --argstr skip-prompt true --argstr commit true --argstr package n8n` updates the version, hashes and creates a commit on the current branch (git tree must be clean before starting it). You can read more about it here: https://github.com/NixOS/nixpkgs/blob/6b51cbf735e07b2851dc3fc78dd6ff41198dd393/pkgs/README.md#automatic-package-updates.

I'll reopen and draft it, otherwise probably we will get another downgrade PR from the bot while n8n doesn't release a new stable version.
