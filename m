From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dovecot: disable tests on 32-bit to fix build
Date: Thu, 16 Jul 2026 13:47:28 +0000
Message-ID: <542559.c4992652281@nixpkgs.nixlore.dev>
In-Reply-To: <542559@nixpkgs.nixlore.dev>
References: <542559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542559#issuecomment-4992652281
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, the NixOS module sets `systemd.services.dovecot.serviceConfig.SystemCallArchitectures = "native";` as security hardening and that is what's causing it to fail. When I change it to `"all"`, it gets further, but then fails trying to `dlopen()` a PAM module, which is probably expected. I think everything is good.
