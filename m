From: "linusemr618" <linusemr618@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.9.0
Date: Thu, 15 Oct 2026 14:42:51 +0000
Message-ID: <557198.rc4284423773@nixpkgs.nixlore.dev>
In-Reply-To: <557198.rc4198241005@nixpkgs.nixlore.dev>
References: <557198@nixpkgs.nixlore.dev> <557198.rc4198241005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557198#discussion_r4284423773
X-GitHub-Login: linusemr618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix

Thank you for finding that out. The isolated linker changes the layout of `node_modules`. The SDK sources in `client/js` and `incubating/account/js` can no longer find their dependencies there, which leads to the issue from the comment above. I changed the paths in `cli/tsconfig.json` so bun builds the SDK copies inside `node_modules` instead, which do find their dependencies. That lets us use the isolated linker without a patch or extra bun config.
