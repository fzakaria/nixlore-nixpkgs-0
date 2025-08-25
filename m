From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] makeModulesClosure: Add allowEmpty to harden against modules vanishing
Date: Mon, 25 Aug 2025 20:16:52 +0000
Message-ID: <436304.c3221613912@nixpkgs.nixlore.dev>
In-Reply-To: <436304@nixpkgs.nixlore.dev>
References: <436304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436304#issuecomment-3221613912
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not only a weird edge case, as due to how the options compose in the NixOS modules system, allowMissing is de-facto required in some use-cases. (See e.g. https://github.com/NixOS/nixpkgs/issues/154163#issuecomment-1008362877 )

Note that nowadays you can do things like `boot.initrd.availableKernelModules.foo = lib.mkForce false;` to disable unavailable kernel modules rather than setting `allowMissing = true;`.
