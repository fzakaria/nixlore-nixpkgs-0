From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: disable MemoryDenyWriteExecute when lua with luajit is enabled
Date: Sat, 11 Jul 2026 23:29:18 +0000
Message-ID: <540563.c4949151778@nixpkgs.nixlore.dev>
In-Reply-To: <540563@nixpkgs.nixlore.dev>
References: <540563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540563#issuecomment-4949151778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are right. I was assesing it wrong. I did some more testing and setting services.nginx.lua.enable correctly enable things and I found why and how I hit this before: when setting package to pkgs.openresty and using brotli the derivations do not match as brotli adds a new build input, hence the condition package = pkgs.openresty is no longer matching.

Going to open a revert for this PR and a fix for the real problem.
