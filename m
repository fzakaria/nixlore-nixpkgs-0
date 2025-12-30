From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Tue, 30 Dec 2025 16:58:06 +0000
Message-ID: <475139.c3699943413@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3699943413
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sinelaw Did I miss a flag when building the editor? As far as I can see no builtin plugins are built by default.

Regarding the plugin directory: Apart from builtin plugins those I would expect them to be  packaged in separate nixpkgs packages, then when we build the package that contains the editor with all plugins we use a link-farm that collects symlinks to all the plugins in one folder.

One step we often take when packaging binaries which need a setting (most often via an environment variable) to point to specific directories is to generate a binary wrapper which forces that variable when the binary is started.

This would then point to the directory in the nix store that contains the symlinks to all the activated plugins.

Do you have such an environment variable that you already support?
