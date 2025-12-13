From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Sat, 13 Dec 2025 22:34:17 +0000
Message-ID: <448026.rc2616569609@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2616569609
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/go-webring.nix b/nixos/tests/go-webring.nix
> @@ -0,0 +1,48 @@
> [...]
> +              <html>
> +              <head><title>My Webring</title></head>
> +              <body>
> +              <h1>My Webring</h1>
> +              {{ . }}
> +              </body>
> +              </html>
> +            '';

The homePageTemplate is being set to a string value, but the module definition specifies the type as types.path which expects a file path, not inline content. This test will fail at evaluation time due to type mismatch. Either wrap this in pkgs.writeText to create a proper path, or the module's type definition needs to be changed to support inline templates.
