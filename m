From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkYaziPlugin: Allow to specify dependencies
Date: Sat, 18 Apr 2026 20:32:14 +0000
Message-ID: <511091.c4274514477@nixpkgs.nixlore.dev>
In-Reply-To: <511091@nixpkgs.nixlore.dev>
References: <511091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511091#issuecomment-4274514477
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How would this work in generalized way? `yafg` calls bash commands directly, and it doesn't appear that there is a built-in way to set environment variables for the command invocation to pick up. It may be cleaner for each package to be responsible for modifying the lua script to substitute a full-path for each build input reference.

Otherwise, maybe we could depend on `luaposix` and write a wrapper script that imports that, sets the environment variable, and then import the plugin file?
