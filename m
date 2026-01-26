From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: compiling libblkid-rs for tratisd failed
Date: Mon, 26 Jan 2026 20:22:20 +0000
Message-ID: <484063.c3801587802@nixpkgs.nixlore.dev>
In-Reply-To: <484063@nixpkgs.nixlore.dev>
References: <484063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484063#issuecomment-3801587802
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, I think I can answer that. Nix projects are immutable in isolation (esp. flakes), but nixpkgs is essentially one big project with many sub-packages. When a library is updated, we only update the source file for that library - all programs which use this library will automatically start using the new version. The nixpkgs CI shows the fallout of each change, so usually if a library update causes some project to become unbuildable, this is seen in the pull request. I don't know what exactly happened in this case, but I'm aware that when some very central packages (e.g. compilers) are updated, it's just not practical to fix every possible breakage at once, so a few breakages are temporarily acceptable and the package owners can fix the breakage later.
