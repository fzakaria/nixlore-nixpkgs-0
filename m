From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix(podman): add mandatory runtime dependencies
Date: Thu, 25 Sep 2025 12:56:36 +0000
Message-ID: <444116.c3333814176@nixpkgs.nixlore.dev>
In-Reply-To: <444116@nixpkgs.nixlore.dev>
References: <444116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444116#issuecomment-3333814176
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean we can add those back

Oops, I didn't realize these had previously been deliberately dropped. Are you asking for a revert?

> but running podman by just adding it to `environment.systemPackages` is not a supported configuration either way.

Hm. On the one hand, I feel like packages should endeavor to bundle their runtime dependencies in their wrapper, where possible. Although I appreciate many "service"-style programs only really work when the system as a whole is configured correctly; which is usually the job of a NixOS module.

Does including these in the wrapper negatively affect how the module works? Does it have any benefit for non-NixOS users? Is there a way we can clearly communicate when a package is not intended for direct use, without using its corresponding NixOS module (e.g. `meta.longDescription`)?
