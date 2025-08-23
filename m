From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nsncd: /var/run/nscd/socket cannot be created
Date: Sat, 23 Aug 2025 10:01:41 +0000
Message-ID: <432251.c3216643159@nixpkgs.nixlore.dev>
In-Reply-To: <432251@nixpkgs.nixlore.dev>
References: <432251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432251#issuecomment-3216643159
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tbh the *correct* thing for GDM would be to respect the `--runstatedir` configure flag, so we could pass `--runstatedir=/run` and it'd itself go work in `/run/gdm` instead of trying to use `/var/run/gdm` and exploding in weird ways if it is a symlink. `ensure_dir_with_perms` would be fine *if it were actually the correct dir*.
