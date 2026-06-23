From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Tue, 23 Jun 2026 19:17:53 +0000
Message-ID: <531832.rc3462320556@nixpkgs.nixlore.dev>
In-Reply-To: <531832.patch.8321d6f30211@nixpkgs.nixlore.dev>
References: <531832@nixpkgs.nixlore.dev> <531832.patch.8321d6f30211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832#discussion_r3462320556
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix

Throughout this derivation `finalAttrs.pname` is used. This is not recommend in Nixpkgs as it conflates the Nixpkg's package name, and the name of the package, or in this case the name of the binary. They are often seperate, and also often change. So it is best to just write the name explicitly, as Nix isn't really a macro language. 


For example it is not that uncommon common to override pname downstream, and this would completely break anyone who does this.
