From: "rharish101" <rharish101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lldap: password set in environmentFile is ignored
Date: Mon, 19 Jan 2026 17:11:15 +0000
Message-ID: <481049.c3769415042@nixpkgs.nixlore.dev>
In-Reply-To: <481049@nixpkgs.nixlore.dev>
References: <481049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481049#issuecomment-3769415042
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we can probably turn that error into a warning if an environment file is specified. Although, if you just want to get lldap to work (i.e. don't care about this issue specifically) without putting the password in the nix store, the best approach is to create a file with the password (as you already figured out). The location and permissions need to be such that the lldap service can read the file, i.e. it must be readable by the `lldap` user, who is in the `lldap` group.
