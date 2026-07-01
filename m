From: "flashonfire" <flashonfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/matrix-authentication-service: fail read secret file
Date: Wed, 01 Jul 2026 12:55:35 +0000
Message-ID: <537365.c4855098418@nixpkgs.nixlore.dev>
In-Reply-To: <537365@nixpkgs.nixlore.dev>
References: <537365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/537365#issuecomment-4855098418
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From my pov:
- envsubst (option 2) is a bad pattern: it should not be the module's duty to manage secrets templating (+ matrix-authentication-service exposes a way to reference a secret file specifically to avoid having to use substitution tricks)
- env vars (option 4) could be a good idea if it was properly documented and supported upstream. I think depending on undocumented behavior that is subject to change will only add maintenance burden in the future for no real benefit.
 
Also [systemd documentation](https://www.freedesktop.org/software/systemd/man/252/systemd.exec.html#Environment=) discourages the use of envvars for secrets.

So we have options 1 and 3 left. I don't really have a strong opinion between these 2, the only big difference is that dynamicUser=true implies some hardening features, but we explicitly enable them anyway
