From: "airone01" <airone01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] searchix: 0.4.4 -> 0.4.5
Date: Tue, 17 Mar 2026 13:37:29 +0000
Message-ID: <499349.c4075026952@nixpkgs.nixlore.dev>
In-Reply-To: <499349@nixpkgs.nixlore.dev>
References: <499349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499349#issuecomment-4075026952
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@BatteredBunny we could use `doInstallCheck = !stdenv.hostPlatform.isDarwin`.
Also this made me realize that `stdenv.hostPlatform.isLinux` should be replaced with `!stdenv.hostPlatform.isDarwin`, as it's only on Darwin that we can't generate the initial error pages I believe.

(late response, had a busy week :+1:)

Edit: We could steal [`pkgs/by-name/go/golink/darwin-sandbox-fix.patch`](https://github.com/NixOS/nixpkgs/blob/1fe306e29f2950d927b1a82bd4d21806f32b2513/pkgs/by-name/go/golink/darwin-sandbox-fix.patch) instead, which fixes the exact issue we have here.
