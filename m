From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: switching configuration with `etc.overlay` breaks cwd
Date: Thu, 08 Jan 2026 20:31:06 +0000
Message-ID: <477628.c3725657183@nixpkgs.nixlore.dev>
In-Reply-To: <477628@nixpkgs.nixlore.dev>
References: <477628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477628#issuecomment-3725657183
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is unfortunate but unavoidable because we switch the mount points and thus you are actually in a different directory. You will need to change into `/etc` again after switching before `getcwd()` can work again.
