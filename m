From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatgpt: support linux
Date: Sun, 04 Oct 2026 10:24:10 +0000
Message-ID: <551713.rc4177097350@nixpkgs.nixlore.dev>
In-Reply-To: <551713.rc4174682355@nixpkgs.nixlore.dev>
References: <551713@nixpkgs.nixlore.dev> <551713.rc4174682355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551713#discussion_r4177097350
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/launcher.nix b/pkgs/by-name/ch/chatgpt/launcher.nix
> @@ -0,0 +1,113 @@
> +# Electron rewrites bundled plugin manifests, so they need a writable copy.

Yes, I agree with you. Actually, this wrapper started with only a few lines, but it got bigger as I tried to solve problems like how to do GC and then how to solve the issues caused by GC itself.

After digging around for a while, I realized that we can just use `systemd user tmpfiles` to handle that! I think that would make the wrapper small and clean again.
