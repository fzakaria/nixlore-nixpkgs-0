From: "tihuang02" <tihuang02@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aider-chat: ImportError: cannot import name '_imaging' from 'PIL'
Date: Thu, 19 Mar 2026 20:28:28 +0000
Message-ID: <437839.c4093103518@nixpkgs.nixlore.dev>
In-Reply-To: <437839@nixpkgs.nixlore.dev>
References: <437839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437839#issuecomment-4093103518
X-GitHub-Login: tihuang02
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe, in the spirit of Nix, all the tools run by aider through the subprocess call should be responsible for setting up their own environments.

For example, if aider need to run _somelinter_, this _somelinter_ would be a nix package with its own wrapper at /nix/store/<hashed-path-to-somelinter/bin/somelinter-wrapper, which would setup its python version, PYTHONPATH, etc. It should not rely on any assumption of the parent environment.

awscli had same issue #47900 and fixed by unsetting PYTHONPATH #428297.
