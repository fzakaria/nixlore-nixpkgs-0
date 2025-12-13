From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-webring: init at 2024-12-18, nixos/go-webring: init module
Date: Sat, 13 Dec 2025 22:34:17 +0000
Message-ID: <448026.rc2616569604@nixpkgs.nixlore.dev>
In-Reply-To: <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
References: <448026@nixpkgs.nixlore.dev> <448026.patch.4ac79e0ba333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448026#discussion_r2616569604
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/go-webring.nix b/nixos/modules/services/web-apps/go-webring.nix
> @@ -0,0 +1,153 @@
> [...]
> +      };
> +
> +      homePageTemplate = mkOption {
> +        type = types.path;
> +        description = ''
> +          This should be any HTML file with the string "{{ . }}" placed
> +          wherever you want the table of members inserted. This table is
> +          plain HTML so you can style it with CSS.

The description should clarify that this option expects a file path, not inline HTML content. The current description could be misinterpreted to suggest that inline HTML can be provided directly. Consider adding an example that shows how to use pkgs.writeText for inline templates if that's a supported use case.
```suggestion
          Path to an HTML file to use as the homepage template. The file should contain the string "{{ . }}" wherever you want the table of members inserted. This table is plain HTML so you can style it with CSS.

          Note: This option expects a file path, not inline HTML content. If you want to provide inline HTML as a template, you can use `pkgs.writeText` to create a file, for example:

            homePageTemplate = pkgs.writeText "template.html" ''
              <html>
                <body>
                  <h1>Welcome to the Webring!</h1>
                  <div>
                    {{ . }}
                  </div>
                </body>
              </html>
            '';
```
