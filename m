From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Wed, 21 Jan 2026 09:13:59 +0000
Message-ID: <481126.c3776996512@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3776996512
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Therefore, `redmine` derivation replaces the state directories in `$out` with symlinks to `/run/redmine` because it doesn't know the NixOS configuration. It's up to the NixOS to point these symlinks to the correct location.

Does the runtime dir only contain this generation-lifetime state (i.e. symlinks) or does it also contain service-lifetime scoped state?
 
Because if it's only generation-lifetime state, it should simply not be a systemd runtime dir but rather controlled by tmpfilesd.
