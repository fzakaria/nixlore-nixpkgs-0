From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hyprland: wrapper source is a bash script and fails the ensure-wrapper-integrity ELF check
Date: Mon, 12 Oct 2026 08:28:06 +0000
Message-ID: <573049.c6120577221@nixpkgs.nixlore.dev>
In-Reply-To: <573049@nixpkgs.nixlore.dev>
References: <573049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573049#issuecomment-6120577221
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`makeBinaryWrapper` is arguably the correct fix. It'll still drop `AT_SECURE` once we migrate wrappers to overlayfs (#570566), but is significantly better than status quo. As it stands, anyone can inject some code running with `cap_sys_nice` using `$BASH_ENV` and reschedule any process on the system - including making stuff like audit logs lowest priority and stalling it to nothing, which is bad. Luckily this is not an suid-root wrapper, "just" a capability, but it can still be abused. `makeBinaryWrapper` would avoid this failure mode. That was the point of the check.
