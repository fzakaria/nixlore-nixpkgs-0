From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchShebangs: fails with "chmod: [script]: new permissions are [...], not [...]"
Date: Sun, 16 Nov 2025 23:12:22 +0000
Message-ID: <462298.c3539463714@nixpkgs.nixlore.dev>
In-Reply-To: <462298@nixpkgs.nixlore.dev>
References: <462298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462298#issuecomment-3539463714
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it's sufficient to change the `chmod -w` and `chmod +w` in `patchShebangs` introduced in [2029515](https://github.com/NixOS/nixpkgs/commit/2029515f40f7289793da95972bd4b81ff25053d2) to `chmod u-w` and `chmod u+w`

I'd say `a`, not `u`, so that all the permissions are coherent. (`u` might work, but `a` still seems safer.)
