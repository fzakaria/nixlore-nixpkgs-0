From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot_4_7: init at 4.7-stable
Date: Tue, 23 Jun 2026 18:31:14 +0000
Message-ID: <533148.rc3462041161@nixpkgs.nixlore.dev>
In-Reply-To: <533148.patch.4d2c1e88b4ba@nixpkgs.nixlore.dev>
References: <533148@nixpkgs.nixlore.dev> <533148.patch.4d2c1e88b4ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533148#discussion_r3462041161
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix

I believe this is causing the problem with godot-mono on darwin.  Because of `__structuredAttrs`, this needs to be `"${sconsFlags[@]}"` now.  The fix should go in the first commit.

I'm not seeing any other obvious problems like this.
