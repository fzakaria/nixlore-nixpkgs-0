From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 11:15:22 +0000
Message-ID: <575839.rc4313161801@nixpkgs.nixlore.dev>
In-Reply-To: <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev> <575839.patch.6010c68c6ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#discussion_r4313161801
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/magpie/nix-support.patch b/pkgs/by-name/ma/magpie/nix-support.patch
> @@ -0,0 +1,152 @@
> [...]
> + 
> +@@ -42,6 +46,9 @@ func self() (string, error) {
> + 	if p := os.Getenv("APPIMAGE"); p != "" {
> + 		return p, nil
> + 	}
> ++	if nixSelf != "" {
> ++		return nixSelf, nil
> ++	}

What's the purpose of this?  Can we just directly block updates?  There's no need to check /nix/store prefix?
