From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/meilisearch: harden
Date: Thu, 24 Jul 2025 00:00:46 +0000
Message-ID: <427768.c3111518270@nixpkgs.nixlore.dev>
In-Reply-To: <427768@nixpkgs.nixlore.dev>
References: <427768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427768#issuecomment-3111518270
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, i agree. It's kinda daunting to have so many hardening options to configure per-service. It also adds a lot of noise to the module; for someone entirely unfamiliar with systemd, it can be hard to see which options are "needed" and which ones are just to decrease attack surface. I know, because this is how i felt starting with NixOS.

Maybe "hardening options groups" is somewhat difficult to define; but systemd actively recommends turning on several options like `ProtectSystem=`, `ProtectHome=`, `PrivateTmp=`, `PrivateDevices=`, and so on. The only reason they're not on by default, is because that would break a lot of expectations if you don't know that they were set, so it's bad to have them implicitly enabled, but it also sucks to have to enable them all one by one. It would perhaps be neat to have a single option to import several recommended options that can apply to nearly all services. Similar to the `@system-service` syscall filter, but a nix option like `useDefaultHardeningParameters = true;` which would automatically enable many of the aforementioned options. I think just a single such parameter would help a lot.
